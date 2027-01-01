{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.110";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10799/675/MapUtils-v1.10.110-forever.zip";
      hash = "sha256-KbVaGfnIamZOAyJ5IlgMRDl+EjdOX9HL+V78Wod+rwg=";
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
