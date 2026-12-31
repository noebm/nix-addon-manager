{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.107";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10755/97/MapUtils-v1.10.107-forever.zip";
      hash = "sha256-uNCqFDn6VasGsgm+MvaHnmnQszoVT7b9mxoqR9GfNro=";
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
