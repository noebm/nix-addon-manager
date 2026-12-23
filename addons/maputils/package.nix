{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.86";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10539/773/MapUtils-v1.10.86-forever.zip";
      hash = "sha256-P+b8xv9Xi44InhwpZen/jrQVCO7lw0mGZTLkHEu4UZ8=";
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
