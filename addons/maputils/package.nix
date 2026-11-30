{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.9.7";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9919/279/MapUtils-v1.9.7-forever.zip";
      hash = "sha256-As56nylJdsOIenn0+S3afd7kGXai1oh23WuNQvDzhQg=";
    })
  ];

  addonDirectories = [ "MapUtils" ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "MapUtils";
    description = "Dungeon maps, travel routes, and world map improvements for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/maputils";
    license = lib.licenses.gpl3Only;
  };
}
