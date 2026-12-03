{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9972/579/MapUtils-v1.10.0-forever.zip";
      hash = "sha256-HcQcIBtko5XMzHjr4pxsmKNU7YCCniSgrb2E6VrxBtU=";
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
