{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.66";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10427/538/MapUtils-v1.10.66-forever.zip";
      hash = "sha256-O2GQi1Nbr96wlPS86qhlTS2//Lsc0Ga85z4MNRFFi3I=";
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
