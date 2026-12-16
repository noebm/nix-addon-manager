{ pkgs }:

let
  scope = pkgs.lib.makeScope pkgs.newScope (self: {
    mkAddon = self.callPackage ../lib/mk-addon.nix { };
    mkAddonBundle = self.callPackage ../lib/mk-addon-bundle.nix { };

    angleur = self.callPackage ./angleur/package.nix { };
    atlasloot-classic-forever = self.callPackage ./atlasloot-classic-forever/package.nix { };
    books-on-map-forever = self.callPackage ./books-on-map-forever/package.nix { };
    dungeonjournal = self.callPackage ./dungeonjournal/package.nix { };
    faster-loot = self.callPackage ./faster-loot/package.nix { };
    forever-leveling-bis = self.callPackage ./forever-leveling-bis/package.nix { };
    forever-loot-sparkles = self.callPackage ./forever-loot-sparkles/package.nix { };
    forever-trinket-menu = self.callPackage ./forever-trinket-menu/package.nix { };
    gargul = self.callPackage ./gargul/package.nix { };
    gathermate2 = self.callPackage ./gathermate2/package.nix { };
    gearquest-forever = self.callPackage ./gearquest-forever/package.nix { };
    goonberg-data = self.callPackage ./goonberg-data/package.nix { };
    goonberg-terminal = self.callPackage ./goonberg-terminal/package.nix { };
    kill-on-sight = self.callPackage ./kill-on-sight/package.nix { };
    layer-swap = self.callPackage ./layer-swap/package.nix { };
    lfg-forever = self.callPackage ./lfg-forever/package.nix { };
    maputils = self.callPackage ./maputils/package.nix { };
    spellactivationoverlay = self.callPackage ./spellactivationoverlay/package.nix { };
    spoken-english = self.callPackage ./spoken-english/package.nix { };
  });
in
{
  inherit (scope)
    angleur
    atlasloot-classic-forever
    books-on-map-forever
    dungeonjournal
    faster-loot
    forever-leveling-bis
    forever-loot-sparkles
    forever-trinket-menu
    gargul
    gathermate2
    gearquest-forever
    goonberg-data
    goonberg-terminal
    kill-on-sight
    layer-swap
    lfg-forever
    maputils
    spellactivationoverlay
    spoken-english
    ;
}
