{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.9.9";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9940/865/MapUtils-v1.9.9-forever.zip";
      hash = "sha256-4CXRUdFv2jaJUeqimOi70dISLQWIm7hWOWV/i2132/M=";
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
