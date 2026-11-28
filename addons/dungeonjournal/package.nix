{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "2.1.8";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9869/841/DungeonJournal2.1.8.zip";
      hash = "sha256-33s783RZr2j/iivWbwctC1lJn7TY4LUIdZe49GK1PKo=";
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
