{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "3.0.15";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10518/881/DungeonJournal3.0.15.zip";
      hash = "sha256-RTh8oRE23H3rRG/dFDC/R6QD6KzjeqzlMMU3wPW4Dvw=";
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
