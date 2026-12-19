{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "3.0.13";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10431/918/DungeonJournal3.0.13.zip";
      hash = "sha256-TC45kv6uePGX2I1XJ1u5bNfC3rE9Lvyfn1oKOjq97QA=";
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
