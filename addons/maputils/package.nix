{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.84";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10525/27/MapUtils-v1.10.84-forever.zip";
      hash = "sha256-h2kqSdoUGj5GGRiroLZzxgnw2ynPsPH3UiuUu4Fehw4=";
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
