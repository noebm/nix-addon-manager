{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "4.0.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10613/408/DungeonJournal4.0.2.zip";
      hash = "sha256-xQF9SRiqVSPaibJprBjn7T093YCf/WM2qCWAOMP7dmA=";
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
