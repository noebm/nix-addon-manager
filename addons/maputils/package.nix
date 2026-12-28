{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.90";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10666/728/MapUtils-v1.10.90-forever.zip";
      hash = "sha256-Z1xCCU/uxnlNpMe0YRi+M0YGvlrzkBLO9wrR1+H0nTo=";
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
