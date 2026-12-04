"""Generate a pinned addon package from a CurseForge project or file link."""

import argparse
import json
import re
import sys
from pathlib import Path
from urllib.error import URLError

from .main import download
from .releases import _api
from .releases._api import json_dict
from .releases.curseforge import download_url, find_project, parse_curse_file


def parse_link(link: str) -> tuple[str, int | None]:
    match = re.fullmatch(
        r"https://(?:www\.)?curseforge\.com/wow/addons/([a-z0-9-]+)(?:/files/(\d+))?/?(?:\?[^#]*)?(?:#.*)?",
        link,
    )
    if match is None:
        raise ValueError("Expected a CurseForge WoW addon project or file URL")

    return match[1], int(match[2]) if match[2] else None


def nix_string(value: str) -> str:
    return json.dumps(value, ensure_ascii=False).replace("${", r"\${")


def generate(
    link: str,
    *,
    interface: int | None = None,
    flavor: str | None = None,
    version_toc: str | None = None,
) -> str:
    slug, file_id = parse_link(link)
    project = find_project(slug)
    if "name" not in project or "summary" not in project:
        raise ValueError("CurseForge project is missing name or summary")

    base = f"https://api.curseforge.com/v1/mods/{project['id']}/files"
    if file_id is not None:
        release = parse_curse_file(
            json_dict(_api.request_json(f"{base}/{file_id}")).get("data")
        )
    else:
        releases = [parse_curse_file(value) for value in _api.pages(base, curse=True)]
        stable = [
            file
            for file in releases
            if file.get("releaseType") == 1 and file.get("isAvailable", False)
        ]
        if not stable:
            raise ValueError(
                "Project has no available stable releases; supply a file URL"
            )

        release = max(stable, key=lambda file: (file["fileDate"], file["id"]))

    url = download_url(release)
    if not url:
        raise ValueError("Release has no download URL or filename")

    digest, directories, version = download(url, interface, version_toc=version_toc)
    if not version:
        raise ValueError(
            "Archive has no TOC version; specify --version-toc for the main addon"
        )

    q = nix_string
    compatibility = ""
    if flavor is not None and interface is not None:
        compatibility = f"  gameCompatibility = {{\n    flavor = {q(flavor)};\n    interface = {interface};\n  }};\n"

    toc = f"  passthru.versionToc = {q(version_toc)};\n" if version_toc else ""
    return f"""{{ lib, mkAddon, fetchurl }}:

mkAddon {{
  pname = {q(slug)};
  version = {q(version)};

  srcs = [
    (fetchurl {{
      url = {q(url)};
      hash = {q(digest)};
    }})
  ];

  addonDirectories = [ {" ".join(q(name) for name in sorted(directories))} ];
{compatibility}{toc}
  meta = {{
    displayName = {q(project["name"])};
    description = {q(project["summary"])};
    homepage = {q(f"https://www.curseforge.com/wow/addons/{slug}")};
    license = lib.licenses.unfree;
  }};
}}
"""


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("url")
    parser.add_argument(
        "--output",
        type=Path,
        help="Write a new file, creating missing parent directories",
    )
    parser.add_argument(
        "--interface", type=int, help="Require this TOC interface version"
    )
    parser.add_argument(
        "--flavor", help="Game flavor, e.g. forever (requires --interface)"
    )
    parser.add_argument("--version-toc", help="Archive path of the main addon's TOC")
    args = parser.parse_args()
    if (args.interface is None) != (args.flavor is None):
        parser.error("--interface and --flavor must be supplied together")

    try:
        result = generate(
            args.url,
            interface=args.interface,
            flavor=args.flavor,
            version_toc=args.version_toc,
        )
        if args.output:
            args.output.parent.mkdir(parents=True, exist_ok=True)
            with args.output.open("x", encoding="utf-8") as output:
                output.write(result)
        else:
            sys.stdout.write(result)
    except (ValueError, TypeError, OSError, URLError) as error:
        parser.exit(1, f"error: {error}\n")


if __name__ == "__main__":
    main()
