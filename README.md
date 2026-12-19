# nix-addon-manager

Reproducible Nix packages and a declarative installer for World of Warcraft addons.
Select addons in a Nix configuration, preview the changes, and apply them to a
game installation independently of your host configuration.

The project is still at an early stage; expect some slop.

## Usage

> [!NOTE]
> Requires Nix with flakes enabled.

Run the commands in this section with `nix run github:noebm/nix-addon-manager --`
(or explicitly `nix run github:noebm/nix-addon-manager#installer --`), followed by
the command and its arguments.

### TLDR

Find your local game installations:

```sh
nix run github:noebm/nix-addon-manager -- discover
```

Use the printed path for `installation.gamePath` below.

Save your [addon selection](#updating-addons) as `addons.nix`, for example:

```nix
{ addons, ... }:
{
  installation = {
    gamePath = "/path/to/WoW/_forever_";
    addons = [
      addons.spoken-english
      addons.atlasloot-classic-forever
    ];
  };
}
```

Apply it to your game installation:

```sh
nix run github:noebm/nix-addon-manager -- update ./addons.nix --apply
```

> [!TIP]
> If expected updates are not found, add `--refresh` before the `--` separator
> to refresh Nix's cache: `nix run --refresh github:noebm/nix-addon-manager -- update ...`.

Omit `--apply` to [preview the changes](#updating-addons) first.

### Updating addons

The configuration is a Nix module with required `installation.gamePath` (a nonempty string)
and `installation.addons` (a list of packages) options. It receives `addons`, `pkgs`, and `lib`;
unfree addons are enabled. Module `imports` and option merging are supported.
The installer leaves unrelated addons and `WTF` settings untouched. It rejects
mismatched game flavors and newer addon interfaces, and warns about older ones.

Edit `addons.nix` and use these commands to preview, apply, or export your selection:

| Arguments | Action |
| --- | --- |
| `update ./addons.nix [--apply]` | Show addon changes; use `--apply` to apply them. |
| `export ./addons.nix --output ./addons.zip` | Export the selected addons as a ZIP archive. |

Configurations must return an attribute set containing `installation.gamePath`
and `installation.addons`.
Updates use `installation.gamePath` from the configuration.
Use a quoted string for `installation.gamePath` (including `~/...` for a home-relative path).

Addon versions are pinned in this repository.

For ZIP exports, extract the archive into `Interface/AddOns` on the target machine. The ZIP
must not already exist. Export creates no installation state and ignores `gamePath`.

### Recovery

Use `recover ./addons.nix` to recover an interrupted installation using the
configuration's `installation.gamePath`, or `recover <game-directory>` to recover directly
without a configuration or Nix evaluation.

Applied updates keep the installed addons rooted in the Nix store and remove
superseded roots. Previous builds can be reused until Nix garbage collection
removes them. Run `nix run github:noebm/nix-addon-manager -- cleanup` to release
inactive roots across all saved installations and all roots for deleted games.
Cleanup skips busy installations and interrupted transactions; recover and rerun
cleanup as needed. Run Nix garbage collection afterward to reclaim unused store
contents. Current roots are preserved when older state has no recorded game path.

## Supported addons

List all addons with their exported name (for use as `addons.<name>` in
`addons.nix`), display name, pinned version, description, and homepage:

```sh
nix eval --json github:noebm/nix-addon-manager#addonList
```

In a local checkout, use `nix eval --json .#addonList`.

| Addon | Package | Notes |
| --- | --- | --- |
| Angleur | `angleur` | One-button fishing and automatic fishing gear; WoW Forever 1.60.1 (interface 16001); unfree |
| AtlasLoot Classic Forever | `atlasloot-classic-forever` | BiS tooltips; WoW Forever 1.60.1 (interface 16001) |
| Books on Map Forever | `books-on-map-forever` | Library book tracking; WoW Forever 1.60.1 (interface 16001); unfree |
| Spoken | `spoken-english` | All English voice packs; unfree audio |
| DungeonJournal | `dungeonjournal` | Dungeon boss loot and quests; WoW Forever 1.60.1 (interface 16001); unfree |
| Faster Loot | `faster-loot` | Instant looting of mobs and containers; WoW Forever 1.60.1 (interface 16001); unfree |
| Forever Leveling BiS | `forever-leveling-bis` | Best-in-slot leveling gear from quests, dungeons and crafting; WoW Forever 1.60.1 (interface 16001); unfree |
| Forever Loot Sparkles | `forever-loot-sparkles` | Keeps quest item loot sparkles enabled after graphics changes; WoW Forever 1.60.1 (interface 16001) |
| Forever Trinket Menu | `forever-trinket-menu` | Quick trinket swapping, combat queue and auto-rotation; WoW Forever 1.60.1 (interface 16001) |
| Gargul | `gargul` | GDKP, soft reserves, loot council and auto looting; WoW Forever 1.60.1 (interface 16001); unfree |
| GatherMate2 | `gathermate2` | Gathering node tracking on the world map and minimap; WoW Forever 1.60.1 (interface 16001); unfree |
| GearQuest Forever | `gearquest-forever` | Leveling gear upgrades and hunt tracking; WoW Forever 1.60.1 (interface 16001); unfree |
| Goonberg Data | `goonberg-data` | Auction house prices; requires Goonberg Terminal; unfree |
| Goonberg Terminal | `goonberg-terminal` | Auction house trading terminal; WoW Forever 1.60.1 (interface 16001); unfree |
| Kill on Sight | `kill-on-sight` | Hostile player and guild tracking with nearby alerts; WoW Forever 1.60.1 (interface 16001) |
| Layer-Swap | `layer-swap` | One-click layer swapping and hosting; WoW Forever 1.60.1 (interface 16001); unfree |
| LFG Forever | `lfg-forever` | Dungeon group finder with role, class and level filters; WoW Forever 1.60.1 (interface 16001) |
| MapUtils | `maputils` | Dungeon maps, travel routes, and world map improvements; WoW Forever 1.60.1 (interface 16001) |
| SpellActivationOverlay | `spellactivationoverlay` | Spell activation overlays and glowing action buttons; WoW Forever 1.60.1 (interface 16001) |

## Package structure

- `addons/<name>/`: addon packages and fixed bundles.
- `pkgs/<name>/package.nix`: packages for the installer and updater tools.
- `addon_manager/`: shared Python client types and the `installer/` and `updater/` subpackages.
- `tests/`: shared client tests, tool tests, and Nix integration tests in `integration/`.
- `lib/`: shared addon and bundle builders, and manifest evaluation.

Addon and tool packages are exposed through the flake's `packages` output.
Releases and download hashes are pinned in addon and component definitions;
`flake.lock` pins the flake's dependencies.

## Storage

Addon files and generated manifests live in the Nix store. The game's addon
directory contains links to the addon files.

Installer files live under
`$XDG_STATE_HOME/nix-addon-manager/<installation-id>/`, defaulting to
`~/.local/state/nix-addon-manager/<installation-id>/`. Each game installation has
its own directory. To change this location, set `XDG_STATE_HOME` to an absolute
path outside the game directory.

| Location within that directory | Contents |
| --- | --- |
| `state.json` | Installed selection and managed directory ownership. |
| `lock` | Lock file preventing concurrent operations. |
| `transaction/` | Pending installation journal, staged links, and recovery links. |
| `backups/<transaction-id>/` | Previous addon links retained after changes (may become dangling after GC). |
| `roots/<generation-id>` | Nix GC root keeping the installed manifest and addons available. |

Applied updates and recovery remove inactive generation roots, including roots
retained by older versions. Nix can reuse previous builds until garbage collection
removes them. Backups retain links only; they do not keep old store contents alive.
The storage directory remains named `roots/` for compatibility.

## Updating releases

The updater checks for new stable releases, validates the client-selected TOCs,
and updates pinned versions and hashes. See [Contributing](CONTRIBUTING.md) for
package metadata and bundled addon version selection.

Set `CURSEFORGE_API_KEY` for CurseForge addons, including Spoken’s English audio
packs. Spoken’s main addon uses GitHub; `GITHUB_TOKEN` is optional for
authenticated GitHub requests.

Preview updates in a writable checkout:

```sh
nix run .#updater
```

Build and validate updates, then write the pins:

```sh
nix run .#updater -- --apply
```

Use `--addon <package-name>` to select one addon.

### GitHub Actions

The `Update addons` workflow builds and validates updates,
then commits changed pins directly to the default branch.

Add `CURSEFORGE_API_KEY` as a repository Actions secret and allow the workflow's
`GITHUB_TOKEN` to push to the default branch.
