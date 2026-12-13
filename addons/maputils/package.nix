{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.42";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10265/470/MapUtils-v1.10.42-forever.zip";
      hash = "sha256-o56BSsuhbtevf/qDkZKXNfYbnTvXFE/i+G8ODh2AvN8=";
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
