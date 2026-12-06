{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "3.0.3";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10092/408/DungeonJournal3.0.3.zip";
      hash = "sha256-Zfx6b9o2/H3cdNYf1BcfZzZLGZnIDCvtsOK9yeIpBws=";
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
