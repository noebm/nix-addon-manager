{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.99";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10694/963/MapUtils-v1.10.99-forever.zip";
      hash = "sha256-zsGxzm2Na59/WRMyKCyzCb1XX8xuYrudAYOeLmExXtE=";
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
