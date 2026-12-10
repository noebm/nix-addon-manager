{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "3.0.6";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10195/358/DungeonJournal3.0.6.zip";
      hash = "sha256-cIcrpEsQnntEJZkynPHpmWLeAhPgr3pTpM+ZipfAupc=";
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
