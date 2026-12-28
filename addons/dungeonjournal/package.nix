{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "4.0.3";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10662/723/DungeonJournal4.0.3.zip";
      hash = "sha256-AbuLCwGppBPxijHg6cUpjx/yVJbmRYH396jPgpg0MOU=";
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
