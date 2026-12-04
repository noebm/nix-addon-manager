{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10009/938/MapUtils-v1.10.1-forever.zip";
      hash = "sha256-lBBIaz8ShOsrsLPAYCoBD0yoQbJXm1PDIrp5osJKlJQ=";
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
