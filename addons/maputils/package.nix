{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.97";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10691/459/MapUtils-v1.10.97-forever.zip";
      hash = "sha256-zIqBEzTVTMcaDoNF1rUfdghI6hxgYs2IjnLYfT6a8ZA=";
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
