"""Discover upstream releases and update pinned Nix addon sources explicitly."""

import argparse
import base64
import difflib
import fcntl
import hashlib
import io
import json
import os
import re
import shutil
import stat
import subprocess
import sys
import tempfile
import time
import zipfile
from collections.abc import Iterable
from dataclasses import dataclass
from pathlib import Path, PurePosixPath
from typing import BinaryIO
from urllib.error import HTTPError
from urllib.parse import urlparse
from urllib.request import Request, urlopen

from addon_manager.client import Client

from . import releases
from .log import logger
from .toc import Toc, select_toc

SOURCE = re.compile(r'url = "([^"\n]+)";\s*hash = "(sha256-[^"\n]+)";')
VERSION = re.compile(r'(?m)^  version = "([^"\n]+)";')


class RangeUnsupported(Exception):
    """The server cannot provide a consistent seekable byte stream."""


class RemoteZip(io.RawIOBase):
    """Seekable HTTP reader for ZIP directory and TOC discovery."""

    def __init__(self, url):
        super().__init__()
        if urlparse(url).scheme != "https":
            raise ValueError("Release downloads must use HTTPS")
        self.url = url
        self.position = 0
        self.size = None
        self.validator = None
        self._range(0, 0)

    def _range(self, start, end):
        headers = {
            "User-Agent": "nix-addon-manager-updater",
            "Range": f"bytes={start}-{end}",
            "Accept-Encoding": "identity",
        }
        if self.validator:
            headers["If-Range"] = self.validator

        try:
            with urlopen(Request(self.url, headers=headers), timeout=60) as response:
                if urlparse(response.url).scheme != "https":
                    raise ValueError("Release download redirected away from HTTPS")
                match = re.fullmatch(
                    r"bytes (\d+)-(\d+)/(\d+)",
                    response.headers.get("Content-Range", ""),
                )
                if response.status != 206 or not match:
                    raise RangeUnsupported()
                first, last, size = map(int, match.groups())
                if (
                    first != start
                    or last != min(end, size - 1)
                    or (self.size is not None and size != self.size)
                ):
                    raise RangeUnsupported()
                validator = response.headers.get("ETag") or response.headers.get(
                    "Last-Modified"
                )
                if self.validator and validator != self.validator:
                    raise RangeUnsupported()
                self.size = size
                self.validator = validator
                data = response.read(last - first + 2)
                if len(data) != last - first + 1:
                    raise RangeUnsupported()
                return data
        except HTTPError as error:
            if error.code in (400, 405, 416, 501):
                error.close()
                raise RangeUnsupported() from error
            raise

    def seekable(self):
        return True

    def tell(self):
        return self.position

    def seek(self, offset: int, whence: int = 0) -> int:
        assert self.size is not None

        position = offset + (
            self.position if whence == 1 else self.size if whence == 2 else 0
        )
        if whence not in (0, 1, 2) or position < 0:
            raise ValueError("Invalid ZIP seek")
        self.position = position
        return position

    def read(self, size: int = -1) -> bytes:
        assert self.size is not None

        end = self.size if size < 0 else min(self.size, self.position + size)
        if end <= self.position:
            return b""
        data = self._range(self.position, end - 1)
        self.position = end
        return data


def discover_directories(
    url: str,
    interface: int | None,
    *,
    main_addon: str | None = None,
) -> tuple[set[str], str | None]:
    """Read ZIP paths and TOCs through ranges, falling back when unsupported.

    Discovery is not full archive validation or cryptographic verification.
    """
    try:
        with RemoteZip(url) as source:
            return validate_archive(
                source,
                interface,
                check_crc=False,
                main_addon=main_addon,
            )
    except RangeUnsupported:
        _, directories, version = download(url, interface, main_addon=main_addon)
        return directories, version


def directory_declaration(directories: Iterable[str]) -> str:
    """Render a deterministic pinned directory declaration."""
    return (
        "addonDirectories = [\n"
        + "".join(f"      {nix_string(name)}\n" for name in sorted(directories))
        + "    ];"
    )


def validate_archive(
    source: BinaryIO | io.RawIOBase,
    interface: int | None,
    *,
    check_crc: bool = True,
    main_addon: str | None = None,
) -> tuple[set[str], str | None]:
    """Validate archive contents and discover the selected TOCs' release version.

    main_addon resolves differing release versions without changing TOC selection
    or relaxing compatibility checks on other applicable addons.

    Raises:
        ValueError: Contents are unsafe, incompatible, ambiguous, or the requested
            main addon has no selected TOC version.
        zipfile.BadZipFile: The archive is not a readable ZIP file.
    """
    directories = set()
    versions: dict[str, set[str]] = {}
    client = Client.from_interface(interface) if interface is not None else None
    tocs: dict[str, dict[str, bytes]] = {}
    with zipfile.ZipFile(source) as archive:
        for entry in archive.infolist():
            name = entry.filename.replace("\\", "/")
            path = PurePosixPath(name)
            mode = entry.external_attr >> 16
            if (
                path.is_absolute()
                or ".." in path.parts
                or not path.parts
                or ":" in path.parts[0]
                or "\x00" in name
                or stat.S_ISLNK(mode)
                or stat.S_IFMT(mode) not in (0, stat.S_IFREG, stat.S_IFDIR)
            ):
                raise ValueError(f"Unsafe archive entry: {name}")
            if not name.endswith("/") and len(path.parts) < 2:
                raise ValueError(f"File outside addon directory: {name}")
            directories.add(path.parts[0])
            if name.lower().endswith(".toc") and len(path.parts) == 2:
                toc = archive.read(entry)
                tocs.setdefault(path.parts[0], {})[path.name] = toc
        bad = archive.testzip() if check_crc else None
        if bad:
            raise ValueError(f"Corrupt archive entry: {bad}")
    if not directories or not tocs:
        raise ValueError("Archive contains no addon TOC files")

    compatible_directories = set()
    incompatible_directories = set()
    for directory, variants in tocs.items():
        if client is None:
            selected = list(variants.values())
        else:
            filename = select_toc(directory, variants, client)
            selected = [variants[filename]] if filename else []

        for content in selected:
            toc = Toc.parse(content).evaluate(client)
            if not toc.allowed:
                continue
            if interface is not None and interface not in toc.interfaces:
                incompatible_directories.add(directory)
                continue

            compatible_directories.add(directory)
            if toc.version:
                versions.setdefault(directory, set()).add(toc.version)

    if main_addon is not None:
        incompatible_directories.update({main_addon} - compatible_directories)
    if incompatible_directories or not compatible_directories:
        raise ValueError(
            f"Incompatible or missing selected TOC for "
            f"{', '.join(sorted(incompatible_directories or tocs))}; expected {interface}"
        )

    release_versions = (
        versions.get(main_addon, set())
        if main_addon is not None
        else {version for values in versions.values() for version in values}
    )
    if main_addon is not None and not release_versions:
        raise ValueError(f"Missing package version in selected TOC for {main_addon}")
    if len(release_versions) > 1:
        hint = "specify the target interface" if main_addon else "specify mainAddon"
        raise ValueError(f"Ambiguous release versions in selected TOCs; {hint}")
    return directories, next(iter(release_versions), None)


def download(
    url: str,
    interface: int | None,
    *,
    main_addon: str | None = None,
) -> tuple[str, set[str], str | None]:
    if urlparse(url).scheme != "https":
        raise ValueError("Release downloads must use HTTPS")
    print(f"Downloading: {url}", file=sys.stderr, flush=True)
    digest = hashlib.sha256()
    with tempfile.TemporaryFile() as archive:
        with urlopen(
            Request(url, headers={"User-Agent": "nix-addon-manager-updater"}),
            timeout=60,
        ) as response:
            if urlparse(response.url).scheme != "https":
                raise ValueError("Release download redirected away from HTTPS")
            total = response.headers.get("Content-Length")
            total = int(total) if total and total.isdigit() else None
            transferred = 0
            started = last_report = time.monotonic()
            if total is not None:
                print(
                    f"  Archive size: {total / 1024**2:.1f} MiB",
                    file=sys.stderr,
                    flush=True,
                )
            while chunk := response.read(64 * 1024):
                digest.update(chunk)
                archive.write(chunk)
                transferred += len(chunk)
                now = time.monotonic()
                if now - last_report >= 5:
                    size = f"{transferred / 1024**2:.1f} MiB"
                    if total:
                        size += (
                            f" / {total / 1024**2:.1f} MiB ({transferred / total:.0%})"
                        )
                    speed = transferred / 1024**2 / max(now - started, 0.001)
                    print(
                        f"  Downloaded {size}, {speed:.2f} MiB/s",
                        file=sys.stderr,
                        flush=True,
                    )
                    last_report = now
            elapsed = time.monotonic() - started
            print(
                f"  Download complete: {transferred / 1024**2:.1f} MiB in {elapsed:.1f}s",
                file=sys.stderr,
                flush=True,
            )
        print(
            "  Validating archive (paths, TOCs, and CRC checks)...",
            file=sys.stderr,
            flush=True,
        )
        archive.seek(0)
        directories, version = validate_archive(
            archive, interface, main_addon=main_addon
        )
        print("  Archive validated", file=sys.stderr, flush=True)
    return "sha256-" + base64.b64encode(digest.digest()).decode(), directories, version


@dataclass
class PendingValidation:
    url: str
    digest: str
    interface: int | None
    directories: set[str]
    main_addon: str | None = None


def propose(
    name: str,
    text: str,
    retriever: releases.Retriever,
) -> tuple[str, list[PendingValidation]]:
    pending_validation: list[PendingValidation] = []
    sources = list(SOURCE.finditer(text))
    directory_block = re.search(r"addonDirectories = \[(.*?)\];", text, re.DOTALL)
    versions = VERSION.findall(text)
    if not sources or not directory_block or len(versions) != 1:
        raise ValueError(f"Unsupported package definition: {name}")
    expected = set(re.findall(r'"([^"\n]+)"', directory_block[1]))
    compatibility = re.search(r"interface = (\d+);", text)
    interface = int(compatibility[1]) if compatibility else None
    main_addon_match = re.search(r'mainAddon = "([^"\n]+)";', text)
    main_addon = main_addon_match[1] if main_addon_match else None
    replacements = []
    directories = set()
    changed = False
    package_version = versions[0]

    homepage_match = re.search(r'homepage = "([^"\n]+)";', text)
    homepage = homepage_match[1] if homepage_match else None

    candidates = []
    digests = {}
    for index, source in enumerate(sources):
        url, old_hash = source.groups()
        release = retriever.retrieve(url, homepage=homepage)
        candidate, new_version = release.url, release.version
        if release.digest:
            digests[candidate] = release.digest

        changed |= candidate != url
        candidates.append((source, candidate, new_version))
    if not changed:
        return text, pending_validation

    for index, (source, candidate, new_version) in enumerate(candidates):
        url, old_hash = source.groups()
        # Validate unchanged components too: the combined directory set must still
        # match the package declaration before publishing updated pins.
        print(f"Checking {name}: {candidate}", flush=True)
        if candidate in digests:
            new_hash = digests[candidate]
            component_directories, toc_version = discover_directories(
                candidate, interface, main_addon=main_addon
            )
            pending_validation.append(
                PendingValidation(
                    url=candidate,
                    digest=new_hash,
                    interface=interface,
                    directories=component_directories,
                    main_addon=main_addon,
                )
            )
        else:
            new_hash, component_directories, toc_version = download(
                candidate, interface, main_addon=main_addon
            )
        if candidate == url and new_hash != old_hash:
            raise ValueError(f"Pinned archive changed upstream: {url}")
        if directories.intersection(component_directories):
            raise ValueError(f"Conflicting component directories in {name}")
        directories.update(component_directories)
        if index == 0 and candidate != url:
            package_version = toc_version or new_version
            if not package_version:
                raise ValueError(f"Missing package version in {name}")
        replacements.append(
            (
                source.start(),
                source.end(),
                f"url = {nix_string(candidate)};\n      hash = {nix_string(new_hash)};",
            )
        )
    if directories != expected:
        replacements.append(
            (
                directory_block.start(),
                directory_block.end(),
                directory_declaration(directories),
            )
        )
    for start, end, replacement in sorted(replacements, reverse=True):
        text = text[:start] + replacement + text[end:]
    proposal = VERSION.sub(
        lambda match: f"  version = {nix_string(package_version)};", text
    )
    if package_version != versions[0]:
        logger.info("%s: %s -> %s", name, versions[0], package_version)

    return proposal, pending_validation


def nix_string(value: str) -> str:
    return json.dumps(value).replace("${", "\\${")


@dataclass
class AddonUpdate:
    originals: dict[Path, str]
    proposals: dict[Path, str]

    def __str__(self) -> str:
        return "".join(
            line
            for path, proposal in self.proposals.items()
            for line in difflib.unified_diff(
                self.originals[path].splitlines(True),
                proposal.splitlines(True),
                fromfile=str(path),
                tofile=str(path),
            )
        )


def update(repository: Path, names: list[str], *, apply: bool = False) -> None:
    """Update addons independently; raise ValueError after reporting any failures."""
    retriever = releases.Retriever()
    failures: list[str] = []
    changed = False

    for name in dict.fromkeys(names):
        try:
            addon_update = check_addon(repository, name, retriever)
            if addon_update is None:
                continue

            print(addon_update, end="")

            if apply:
                apply_update(repository, name, addon_update)
            changed = True
        except (
            OSError,
            ValueError,
            KeyError,
            TypeError,
            zipfile.BadZipFile,
            subprocess.CalledProcessError,
        ) as error:
            logger.warning("%s: update skipped: %s", name, error)
            failures.append(f"{name}: {error}")

    if changed:
        if apply:
            print(
                "Pins updated; review the diff, then run the installer to apply them to the game"
            )
        else:
            print("Preview only; pass --apply to build and write pins")
    elif not failures:
        print("No addon updates proposed")

    if failures:
        raise ValueError("Some addon updates failed: " + "; ".join(failures))


def check_addon(
    repository: Path, name: str, retriever: releases.Retriever
) -> AddonUpdate | None:
    """Propose an update and fully validate its archives.

    Discovery, archive validation, and filesystem errors propagate to the
    caller; no update is returned when any check fails.
    """
    addon_update, pending_validation = _propose_update(repository, name, retriever)
    if not addon_update.proposals:
        return None

    _validate_update(pending_validation)
    return addon_update


def _propose_update(
    repository: Path, name: str, retriever: releases.Retriever
) -> tuple[AddonUpdate, list[PendingValidation]]:
    """Collect proposed pins and pending archive checks for an addon.

    Discovery and filesystem errors propagate to the caller.
    """
    originals = {}
    proposals = {}
    pending_validation = []

    if not re.fullmatch(r"[a-z0-9][a-z0-9-]*", name):
        raise ValueError(f"Invalid addon name: {name}")
    package = repository / "addons" / name / "package.nix"
    components = sorted(package.parent.glob("components/*/package.nix"))
    for path in components or [package]:
        label = f"{name}/{path.parent.name}" if components else name
        original = path.read_text()
        proposal, validations = propose(label, original, retriever)
        pending_validation.extend(validations)

        if proposal != original:
            relative = path.relative_to(repository)
            originals[relative] = original
            proposals[relative] = proposal

    return AddonUpdate(originals, proposals), pending_validation


def _validate_update(pending_validation: list[PendingValidation]) -> None:
    """Prefetch pinned archives and validate contents; errors propagate to the caller."""
    for validation in pending_validation:
        result = subprocess.run(
            [
                "nix",
                "store",
                "prefetch-file",
                "--json",
                "--expected-hash",
                validation.digest,
                validation.url,
            ],
            check=True,
            stdout=subprocess.PIPE,
            text=True,
        )
        archive = Path(json.loads(result.stdout)["storePath"])
        with archive.open("rb") as source:
            directories, _ = validate_archive(
                source,
                validation.interface,
                main_addon=validation.main_addon,
            )
        if directories != validation.directories:
            raise ValueError(
                f"Addon directories changed: expected {sorted(validation.directories)}, got {sorted(directories)}"
            )


def _build_update(repository: Path, name: str, addon_update: AddonUpdate) -> None:
    """Build proposed pins in a temporary checkout without modifying the repository.

    Filesystem and build errors propagate to the caller.
    """
    with tempfile.TemporaryDirectory(prefix="nix-addon-update-") as directory:
        staged = Path(directory) / "repository"
        shutil.copytree(
            repository,
            staged,
            ignore=shutil.ignore_patterns(".git", "__pycache__", "result", "result-*"),
        )
        for relative, proposal in addon_update.proposals.items():
            (staged / relative).write_text(proposal)
        subprocess.run(
            [
                "nix",
                "build",
                "--quiet",
                "--no-link",
                "--no-write-lock-file",
                f"path:{staged}#{name}",
            ],
            check=True,
        )


def apply_update(repository: Path, name: str, addon_update: AddonUpdate) -> None:
    """Build proposed pins before writing them, rejecting concurrent edits.

    Raises:
        ValueError: A package changed since the update was proposed.
        OSError: Reading or writing package files failed.
        subprocess.CalledProcessError: The proposed addon failed to build.
    """
    _build_update(repository, name, addon_update)
    _write_update(repository, addon_update)


def _write_update(repository: Path, addon_update: AddonUpdate) -> None:
    """Write pins, raising ValueError on concurrent edits or OSError on I/O failure."""
    for relative, original in addon_update.originals.items():
        if (repository / relative).read_text() != original:
            raise ValueError(
                f"Package {relative} changed during validation; run the updater again"
            )
    for relative, proposal in addon_update.proposals.items():
        path = repository / relative
        with tempfile.NamedTemporaryFile(
            mode="w", dir=path.parent, delete=False
        ) as output:
            temporary = Path(output.name)
            try:
                output.write(proposal)
                output.flush()
                os.fsync(output.fileno())
                os.chmod(temporary, stat.S_IMODE(path.stat().st_mode))
                os.replace(temporary, path)
            finally:
                temporary.unlink(missing_ok=True)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--addon",
        action="append",
        help="Addon to update; repeat to select several (default: all)",
    )
    parser.add_argument(
        "--apply",
        action="store_true",
        help="Build updated packages and write validated pins",
    )
    args = parser.parse_args()
    try:
        repository = Path.cwd()
        # Lock the checkout directory itself, without creating repository files.
        lock = os.open(repository, os.O_RDONLY)
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            names: list[str] = args.addon or sorted(
                path.parent.name
                for path in (repository / "addons").glob("*/package.nix")
            )
            if not names:
                raise ValueError("No addon packages found")
            update(repository, names, apply=args.apply)
        finally:
            os.close(lock)
    except (
        OSError,
        ValueError,
        KeyError,
        TypeError,
        zipfile.BadZipFile,
        subprocess.CalledProcessError,
    ) as error:
        print(f"error: {error}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
