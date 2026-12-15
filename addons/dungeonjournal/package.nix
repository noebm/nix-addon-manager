{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "3.0.10";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10316/87/DungeonJournal3.0.10.zip";
      hash = "sha256-yJWM/jlBgUje9cqodVxSHW8o8PsHSFjVi2HHQbYpioo=";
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
