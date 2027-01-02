{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.112";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10818/106/MapUtils-v1.10.112-forever.zip";
      hash = "sha256-7y6JQUcTVfbyGWeO6L0dicgCBrdaIw5KnDXJ77eZp3Q=";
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
