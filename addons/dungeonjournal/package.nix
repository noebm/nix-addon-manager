{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "2.1.9";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9930/612/DungeonJournal2.1.9.zip";
      hash = "sha256-o0oeja2C8iVERfp4jMi8/muV51+tJiVsxGRTueOMx0A=";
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
