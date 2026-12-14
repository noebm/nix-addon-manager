"""Shared WoW client identity and derived TOC game names."""

import re
from dataclasses import dataclass
from enum import StrEnum

_GAME_TYPES = frozenset(
    {
        "standard",
        "camelot",
        "forever",
        "mists",
        "cata",
        "wrath",
        "tbc",
        "vanilla",
        "plunderstorm",
        "wowhack",
        "mainline",
        "classic",
    }
)


class GameFlavor(StrEnum):
    """Supported game client flavors."""

    RETAIL = "retail"
    CLASSIC = "classic"
    CLASSIC_ERA = "classic-era"
    FOREVER = "forever"

    @classmethod
    def from_product(cls, product: str, major: int, minor: int) -> "GameFlavor | None":
        """Resolve a Blizzard product and version, or return None if unsupported."""
        # The beta product slot can be reused for other Classic releases.
        if product == "wow_classic_beta" and (major, minor) == (1, 60):
            return cls.FOREVER

        return _PRODUCT_FLAVORS.get(product)


_PRODUCT_FLAVORS: dict[str, GameFlavor] = {
    "wow": GameFlavor.RETAIL,
    "wow_classic": GameFlavor.CLASSIC,
    "wow_classic_era": GameFlavor.CLASSIC_ERA,
    "wowf": GameFlavor.FOREVER,
}


@dataclass(frozen=True)
class Client:
    """Game flavor and interface, shared by package targets and installed clients."""

    flavor: GameFlavor
    interface: int

    def __post_init__(self) -> None:
        object.__setattr__(self, "flavor", GameFlavor(self.flavor))

    @classmethod
    def from_interface(cls, interface: int) -> "Client":
        """Infer client identity when only an addon interface is available.

        Raises:
            ValueError: The interface does not identify a supported game type.
        """
        major, minor = interface // 10000, interface // 100 % 100
        if major == 1:
            flavor = GameFlavor.FOREVER if minor >= 60 else GameFlavor.CLASSIC_ERA
        elif major in (2, 3, 4, 5):
            flavor = GameFlavor.CLASSIC
        elif major >= 6:
            flavor = GameFlavor.RETAIL
        else:
            raise ValueError(f"Unsupported client interface: {interface}")

        return cls(flavor, interface)

    @property
    def game(self) -> str:
        """Specific game type used in TOC filenames and conditions.

        Raises:
            ValueError: A Classic interface has no supported TOC game type.
        """
        match self.flavor:
            case GameFlavor.FOREVER:
                return "Camelot"
            case GameFlavor.RETAIL:
                return "Standard"
            case GameFlavor.CLASSIC_ERA:
                return "Vanilla"
            case GameFlavor.CLASSIC:
                games = {2: "TBC", 3: "Wrath", 4: "Cata", 5: "Mists"}
                game = games.get(self.interface // 10000)
                if game is None:
                    raise ValueError(
                        f"Unsupported Classic client interface: {self.interface}"
                    )
                return game

    @property
    def family(self) -> str:
        return (
            "Mainline"
            if self.flavor in (GameFlavor.RETAIL, GameFlavor.FOREVER)
            else "Classic"
        )

    @property
    def alias(self) -> str | None:
        return "Forever" if self.flavor == GameFlavor.FOREVER else None

    def allows(self, value: str) -> bool:
        """Unknown-only lists impose no restriction, as in the client."""
        requested = set(re.split(r"[,\s]+", value.lower())) & _GAME_TYPES
        return not requested or bool(requested & self.game_types)

    @property
    def game_types(self) -> set[str]:
        return {
            value.lower() for value in (self.game, self.family, self.alias) if value
        }
