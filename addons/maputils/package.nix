{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.76";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10493/558/MapUtils-v1.10.76-forever.zip";
      hash = "sha256-nYzbv6cC1T3Hwz+PT8mqe9PAKHzr6XSeNSuyaikUtbA=";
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
