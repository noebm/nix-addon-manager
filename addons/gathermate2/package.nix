{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "gathermate2";
  version = "1.52.8";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10245/933/GatherMate2-1.52.8.zip";
      hash = "sha256-nHc7gUtXn9GwL/Gb6d7fpB+Zoh+OZ85V6AFJsqWQVOk=";
    })
  ];

  addonDirectories = [
    "GatherMate2"
    "GatherMate2Storage_Dragonflight"
    "GatherMate2Storage_TheWarWithin"
    "GatherMate2Storage_Midnight"
  ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "GatherMate2";
    description = "Gathering node tracking on the world map and minimap for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/gathermate2";
    license = lib.licenses.unfree;
  };
}
