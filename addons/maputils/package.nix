{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.9.5";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9882/81/MapUtils-v1.9.5-forever.zip";
      hash = "sha256-c5lYT8F7RDXTPWQiVt/ob1WMv8EWuob/rs0fDFjrS4Q=";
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
