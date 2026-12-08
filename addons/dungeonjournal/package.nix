{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "3.0.4";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10136/276/DungeonJournal3.0.4.zip";
      hash = "sha256-0GdNwq3YCAob9I4QCuOcc2lEPzW+iSH14b6n0+HMCKY=";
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
