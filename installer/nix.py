"""Evaluate and build addon manifests through Nix."""

import json
import subprocess
from pathlib import Path

from .schemas import Manifest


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
