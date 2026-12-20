{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "3.0.14";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10479/924/DungeonJournal3.0.14.zip";
      hash = "sha256-ji0s/1Kk0f0km9qF3PxyUIj5JtoMWifXjXXpMr6tO9w=";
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
