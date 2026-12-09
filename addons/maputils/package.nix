{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.18";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10147/744/MapUtils-v1.10.18-forever.zip";
      hash = "sha256-zJWfDF5CaUfIh8wgDQJiRwkyB2rxTbY3uo6ALA9V9KA=";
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
