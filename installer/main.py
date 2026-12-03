"""Install Nix-built addon directories without owning any game settings."""

import argparse
import errno
import fcntl
import json
import os
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path

from .client import discover_clients
from .delta import display_plan, is_unchanged
from .generations import Generations
from .installation import Installation, selected_directories, validate_tree
from .installations import state_directory
from .schemas import InstallationState, Manifest


def nix_manifest(
    addon_catalog: Path, configuration: Path, *, out_link: Path | None = None
) -> Manifest:
    """Evaluate the selection, or build it with a GC root at out_link."""

    build = out_link is not None
    evaluator = Path(__file__).resolve().parents[1] / "lib/manifest.nix"
    command = [
        "nix",
        "build" if build else "eval",
        "--impure",
        "--json",
    ]
    command.extend(["--file", str(evaluator)])
    command.extend(["--argstr", "addonCatalog", str(addon_catalog)])
    command.extend(["--argstr", "installationFile", str(configuration)])
    command.append("build" if build else "preview")

    if out_link is not None:
        command.extend(["--out-link", str(out_link)])

    result = json.loads(subprocess.check_output(command, text=True))
    if build:
        return Manifest.from_dict(
            json.loads(Path(result[0]["outputs"]["out"]).read_text())
        )

    return Manifest.from_dict(result)


def export_zip(manifest: Manifest, destination: Path) -> None:
    """Publish a compressed, standalone addon set without replacing existing files."""
    selected = selected_directories(manifest)
    sources = {
        name: Path(owner.path) / "share/wow-addons" / name
        for name, owner in selected.items()
    }
    for source in sources.values():
        validate_tree(source)

    with tempfile.TemporaryDirectory(
        prefix=".addon-export-", dir=destination.parent
    ) as temporary:
        archive_path = Path(temporary) / "addons.zip"
        with zipfile.ZipFile(
            archive_path, "w", compression=zipfile.ZIP_DEFLATED, strict_timestamps=False
        ) as archive:
            for name, source in sorted(sources.items()):
                archive.write(source, name)
                for path in sorted(source.rglob("*")):
                    archive.write(path, str(Path(name) / path.relative_to(source)))

        # Publish only a complete archive, and never overwrite another export.
        os.link(archive_path, destination)


# CLI commands


def cleanup() -> None:
    """Release unused roots across saved installations under their locks.

    Busy installations and interrupted transactions are reported and skipped.
    Filesystem errors and invalid saved state propagate to the CLI error handler.
    """
    for control in sorted(state_directory().glob("*")):
        if (
            control.is_symlink()
            or not control.is_dir()
            or (control / "roots").is_symlink()
            or not (control / "roots").is_dir()
        ):
            continue

        fd = os.open(control / "lock", os.O_CREAT | os.O_RDWR | os.O_NOFOLLOW, 0o600)
        with os.fdopen(fd, "w") as lock:
            try:
                fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            except BlockingIOError:
                print(f"Skipping {control.name}: installation is busy", file=sys.stderr)
                continue

            if (control / "transaction").exists():
                print(
                    f"Skipping {control.name}: interrupted transaction; run recover first",
                    file=sys.stderr,
                )
                continue

            state_path = control / "state.json"
            state = (
                InstallationState.from_dict(json.loads(state_path.read_text()))
                if state_path.exists()
                else InstallationState()
            )
            current = state.manifest
            if state.game is not None:
                try:
                    Path(state.game).stat()
                except FileNotFoundError:
                    current = None

            Generations(control, current).prune()

    print(
        "Cleanup complete; run Nix garbage collection to reclaim unused store contents"
    )


def discover(args: argparse.Namespace) -> None:
    clients = discover_clients(args.paths or [Path.home()])
    for game, client in clients:
        path = json.dumps(str(game), ensure_ascii=False).replace("${", "\\${")
        print(f"# {client.flavor} (interface {client.interface})")
        print(f"installation.gamePath = {path};")

    if not clients:
        print("No installations found")


def export(args: argparse.Namespace, addon_catalog: Path) -> None:
    if os.path.lexists(args.output):
        raise FileExistsError(errno.EEXIST, os.strerror(errno.EEXIST), args.output)

    configuration = args.config.resolve(strict=True)
    # Keep the build rooted until all package contents have been archived.
    with tempfile.TemporaryDirectory(prefix="addon-export-") as temporary:
        manifest = nix_manifest(
            addon_catalog,
            configuration,
            out_link=Path(temporary) / "manifest",
        )
        export_zip(manifest, args.output.absolute())
    for package in manifest.packages:
        print(f"exported: {package.name} {package.version}")

    print(f"Export complete: {args.output}")


def update(
    args: argparse.Namespace, addon_catalog: Path, parser: argparse.ArgumentParser
) -> None:
    # MIGRATION (manifest schema 1 -> 2): remove with the hidden CLI option.
    if args.removed_game_path is not None:
        parser.error(
            "--game-path is no longer supported for update; "
            'set installation.gamePath = "/path/to/WoW/_forever_"; in your Nix configuration '
            "and remove --game-path from the command"
        )

    configuration = args.config.resolve(strict=True)
    manifest = nix_manifest(addon_catalog, configuration)
    game_path = Path(manifest.gamePath).expanduser()

    installation = Installation(game_path)
    with installation.lock() as locked:
        plan = locked.reconcile(manifest)
        has_changes = any(not is_unchanged(operation) for operation in plan.values())

        if not args.apply:
            print("Preview only; pass --apply to install")

        display_plan(plan)

        if not has_changes:
            print("No addon updates found")

        if args.apply:
            try:
                if has_changes:
                    root = locked.generations().add()
                    built = nix_manifest(addon_catalog, configuration, out_link=root)
                    if built != manifest:
                        raise ValueError(
                            "Configuration changed during build; preview again"
                        )
                    locked.reconcile(built, apply=True, manifest_root=root)
            finally:
                # Pending transactions may still need both old and new outputs.
                if not installation.transaction.exists():
                    locked.generations().prune()


def recover(args: argparse.Namespace, addon_catalog: Path) -> None:
    target = args.target.expanduser().resolve(strict=True)
    if target.is_dir():
        game_path = target
    else:
        manifest = nix_manifest(addon_catalog, target)
        game_path = Path(manifest.gamePath).expanduser()

    installation = Installation(game_path)
    with installation.lock() as locked:
        if (
            not installation.state_path.exists()
            and not installation.transaction.exists()
        ):
            raise ValueError(
                "No managed addon installation or pending transaction to recover"
            )

        locked.recover()
        locked.generations().prune()
        print("Recovery complete")


def main():
    parser = argparse.ArgumentParser(prog="nix-addon-manager", description=__doc__)
    parser.add_argument(
        "--addon-catalog",
        type=Path,
        required=True,
        help=argparse.SUPPRESS,
    )
    commands = parser.add_subparsers(dest="command", required=True)
    discover_parser = commands.add_parser(
        "discover", help="Locate local game installations for addons.nix"
    )
    discover_parser.add_argument(
        "paths", nargs="*", type=Path, help="Directories to search (default: home)"
    )

    update_parser = commands.add_parser(
        "update", help="Preview or apply an addon selection"
    )
    update_parser.add_argument(
        "config",
        type=Path,
        help="Nix module defining installation.gamePath and installation.addons",
    )
    # MIGRATION (manifest schema 1 -> 2): recognize the removed update option
    # only for guidance; remove together with its error below and migration test.
    update_parser.add_argument(
        "--game-path", dest="removed_game_path", help=argparse.SUPPRESS
    )
    update_parser.add_argument(
        "--apply", action="store_true", help="Build, stage, and install the selection"
    )

    export_parser = commands.add_parser(
        "export", help="Build and export an addon selection as a ZIP"
    )
    export_parser.add_argument(
        "config",
        type=Path,
        help="Nix module defining installation.gamePath and installation.addons",
    )
    export_parser.add_argument(
        "--output", type=Path, required=True, help="Destination ZIP path"
    )

    recover_parser = commands.add_parser(
        "recover", help="Recover an interrupted transaction"
    )
    recover_parser.add_argument(
        "target", type=Path, help="Nix configuration or game directory"
    )

    commands.add_parser(
        "cleanup", help="Release unused GC roots across saved installations"
    )

    args = parser.parse_args()

    try:
        addon_catalog = args.addon_catalog.resolve()

        match args.command:
            case "cleanup":
                cleanup()
            case "discover":
                discover(args)
            case "export":
                export(args, addon_catalog)
            case "update":
                update(args, addon_catalog, update_parser)
            case "recover":
                recover(args, addon_catalog)
    except (
        OSError,
        ValueError,
        TypeError,
        KeyError,
        subprocess.CalledProcessError,
    ) as error:
        print(f"error: {error}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
