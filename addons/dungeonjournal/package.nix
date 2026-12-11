{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "3.0.7";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10215/644/DungeonJournal3.0.7.zip";
      hash = "sha256-d7cvuU3ifRy3VpEeVgk0yQ5HunPA1VkLpu2aM6/AcIg=";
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
