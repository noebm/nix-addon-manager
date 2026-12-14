# Contributing

## Addon packages

Each addon has an `addons/<slug>/package.nix` definition, an export in
`addons/default.nix`, and an entry in the supported addons table in `README.md`.

Archive packages use `mkAddon` with the following data:

| Field | Value |
| --- | --- |
| `pname` | Package slug. |
| `version` | Release version from the archive TOC. |
| `srcs` | Downloads pinned by exact URL and SHA-256 SRI hash. |
| `addonDirectories` | Every shipped addon directory, including bundled modules. |
| `gameCompatibility.flavor` | `"forever"` for WoW Forever. |
| `gameCompatibility.interface` | Interface version from the archive TOCs. |
| `meta.displayName` | Human-readable name for exported addons. |
| `meta.description` | Brief description of the addon. |
| `meta.homepage` | Canonical upstream project URL. |
| `meta.license` | Upstream license; `lib.licenses.unfree` for All Rights Reserved. |

Omit `gameCompatibility` when no restriction is declared. The updater selects
TOCs automatically. If bundled addons have different versions, set
`passthru.mainAddon` to the directory supplying the package version, or pass
`--main-addon` to the generator.

Archives with backslash paths need a custom `installPhase` that normalizes them
to forward slashes.

Fixed bundles use `mkAddonBundle` with `pname`, `version`, `paths` (the component
packages), and `meta`. The builder combines the components' `addonDirectories`
and `srcs`; compatibility remains on each component. Keep separately pinned
component packages under `components/`.

### Generate a CurseForge package

With `CURSEFORGE_API_KEY` set, generate a package from a project or specific file link:

```sh
nix run .#generate-addon -- https://www.curseforge.com/wow/addons/example \
  --flavor forever --interface 16001 --output addons/example/package.nix
```

Project links select the newest stable release across game variants; use a
`/files/<id>` link for a specific release. Review the metadata and license
(defaults to `unfree`) and add the export and README entry described above.

## Validation

Run `nix flake check` for the tool checks and VM-backed integration suites.
To run only the integration suites, use
`nix build .#checks.x86_64-linux.integration --no-link -L`.

`nix build path:.#<slug> --no-link` builds a package, including untracked files.
The installed directories should match the declaration, and `git diff --check`
should pass. Install the built addon in a compatible game client and verify that
it loads without errors and its main functionality works.

Addon commits follow the style `addons: add <slug>`.
