{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.87";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10551/896/MapUtils-v1.10.87-forever.zip";
      hash = "sha256-bSTpvqQ9yumTWksWokyoyQKjatSA1IpVmTmCqzaMSh0=";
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
