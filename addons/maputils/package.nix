{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.68";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10447/877/MapUtils-v1.10.68-forever.zip";
      hash = "sha256-0AqXTlxmuIuHfKCQcHnki4U+ThnHQf9Mw7LgoYRLU+U=";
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
