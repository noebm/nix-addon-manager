{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "3.0.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10042/6/DungeonJournal3.0.2.zip";
      hash = "sha256-6smugojJ3lwYsPTpXhushH1JQOazpvSIrXrlZ5BZ420=";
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
