{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "dungeonjournal";
  version = "3.0.12";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10391/484/DungeonJournal3.0.12.zip";
      hash = "sha256-kTCt9B/sY4oRwuOrDSB3Ur745tCvi42gTzuzlDvaFxw=";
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
