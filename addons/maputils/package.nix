{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.45";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10283/591/MapUtils-v1.10.45-forever.zip";
      hash = "sha256-5JLq6BiUhjTL3Tvwx5cdpYX+mZl4Snko/6FW7BkbSIw=";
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
