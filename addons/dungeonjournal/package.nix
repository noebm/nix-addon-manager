{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "3.0.9";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10288/311/DungeonJournal3.0.9.zip";
      hash = "sha256-lHoDjWSDoh6udITNy9Zt3ynowSx2bmDngky545ThNWU=";
    })
  ];

  addonDirectories = [ "ForeverDungeonJournal" ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "DungeonJournal";
    description = "Dungeon boss loot and quest journal for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/dungeonjournal";
    license = lib.licenses.unfree;
  };
}
