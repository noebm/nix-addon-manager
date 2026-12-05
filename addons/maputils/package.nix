{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.4";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10048/687/MapUtils-v1.10.4-forever.zip";
      hash = "sha256-2F1vJQl/zeT1FYjfIaWnHVEe6xEjlY7t04VQvAsT6vw=";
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
