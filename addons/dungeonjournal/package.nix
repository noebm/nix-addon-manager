{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "3.0.8";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10247/207/DungeonJournal3.0.8.zip";
      hash = "sha256-8d1qVoeAEqg01x80sbOIayQN/l2SZHeD603lHIWavXk=";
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
