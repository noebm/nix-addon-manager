{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.37";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10237/977/MapUtils-v1.10.37-forever.zip";
      hash = "sha256-3NYOxOZOWv4JBveivhtn9GHnmm4YgEqsMblJBCcEs2Q=";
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
