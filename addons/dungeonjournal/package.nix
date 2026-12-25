{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "4.0.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10598/636/DungeonJournal4.0.1.zip";
      hash = "sha256-1sy5ZSw3rdcKVeyqaEsvMKJJR/lXezY7gor346f6UO8=";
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
