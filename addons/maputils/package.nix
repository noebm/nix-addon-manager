{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.85";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10532/609/MapUtils-v1.10.85-forever.zip";
      hash = "sha256-oj1i+KjnWO6QB8PdIkTqLxMTAcdQDhcQWQfbGrOU7p0=";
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
