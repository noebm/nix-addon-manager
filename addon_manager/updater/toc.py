"""TOC metadata and client-specific filename selection, without loading addon code.

Selection and game-type filters follow Wowless's modern client model:
https://github.com/wowless/wowless/blob/71cce9857861ad1758efc11f6dc497d7180e28df/wowless/toc.lua
"""

import re
from collections.abc import Collection
from dataclasses import dataclass

from addon_manager.client import Client

_CONDITION = re.compile(r"\[([^\s\]:]+):?\s*([^\]]*)\]")
_METADATA = re.compile(r"^##\s*([^:]+):\s*(.*)$")


def select_toc(addon: str, filenames: Collection[str], client: Client) -> str | None:
    """Select by filename alone; metadata never causes a fallback to another TOC."""
    names = {name.casefold(): name for name in filenames}
    for suffix in (client.game, client.alias, client.family, ""):
        if suffix is None:
            continue

        for separator in ("-", "_") if suffix else ("",):
            name = names.get(f"{addon}{separator}{suffix}.toc".casefold())
            if name is not None:
                return name
    return None


def _condition_matches(key: str, value: str, client: Client) -> bool:
    """Evaluate conditions on compatibility metadata.

    Raises:
        ValueError: A condition needs client state this updater does not have.
    """
    match key.lower():
        case "allowloadgametype":
            return client.allows(value)
        case "excludeloadgametype":
            return not bool(set(re.split(r"[,\s]+", value.lower())) & client.game_types)
        case "allowload":
            return value.lower() in ("game", "both")
        case "allowloadenvironment" | "loadintoenvironment":
            return value.lower() == "global"
        case _:
            raise ValueError(f"Unsupported condition on TOC metadata: {key}")


@dataclass(frozen=True)
class TocMetadata:
    """Compatibility and version metadata resolved for a client."""

    interfaces: frozenset[int]
    version: str | None
    allowed: bool


@dataclass(frozen=True)
class _MetadataEntry:
    key: str
    value: str
    conditions: tuple[tuple[str, str], ...]


@dataclass(frozen=True)
class Toc:
    entries: tuple[_MetadataEntry, ...]

    @classmethod
    def parse(cls, content: bytes) -> "Toc":
        """Read relevant metadata in order, preserving unevaluated conditions."""
        entries: list[_MetadataEntry] = []
        for line in content.decode("utf-8-sig", errors="replace").splitlines():
            match = _METADATA.match(_CONDITION.sub("", line))
            if match is None:
                continue

            key, value = match[1].strip().lower(), match[2].strip()
            if key not in (
                "interface",
                "version",
                "allowloadgametype",
                "excludeloadgametype",
            ):
                continue

            entries.append(
                _MetadataEntry(
                    key,
                    value,
                    tuple(
                        (key, value.strip()) for key, value in _CONDITION.findall(line)
                    ),
                )
            )
        return cls(tuple(entries))

    def evaluate(self, client: Client | None) -> TocMetadata:
        """Resolve metadata and load restrictions without changing the parsed TOC.

        Without a target client, only unconditional metadata is evaluated.

        Raises:
            ValueError: Relevant metadata has an unsupported inline condition.
        """
        metadata: dict[str, str] = {}
        allowed_games: list[str] = []
        excluded_games: list[str] = []
        for entry in self.entries:
            if entry.conditions and (
                client is None
                or not all(
                    _condition_matches(key, value, client)
                    for key, value in entry.conditions
                )
            ):
                continue

            key, value = entry.key, entry.value
            if key == "allowloadgametype":
                allowed_games.append(value)
            elif key == "excludeloadgametype":
                excluded_games.append(value)
            else:
                metadata[key] = value

        interfaces = frozenset(
            int(token)
            for token in re.split(r"[,\s]+", metadata.get("interface", ""))
            if re.fullmatch(r"[0-9]+", token)
        )
        version = metadata.get("version")
        if version:
            version = re.sub(r"^[vV](?=\d)", "", version)
        allowed = client is None or (
            client.allows(",".join(allowed_games))
            and _condition_matches(
                "ExcludeLoadGameType", ",".join(excluded_games), client
            )
        )
        return TocMetadata(interfaces, version or None, allowed)
