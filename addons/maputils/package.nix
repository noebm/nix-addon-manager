{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10039/26/MapUtils-v1.10.2-forever.zip";
      hash = "sha256-BC8riY8amjHZNKfyrRiBN49M1qNum4BySBkhkaQx354=";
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
