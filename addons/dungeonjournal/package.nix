{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "3.0.11";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10353/33/DungeonJournal3.0.11.zip";
      hash = "sha256-81oGidUPONKCtH30cU0NQpUdmcWmSSq15Yb4sBW2PsA=";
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
