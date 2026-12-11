{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.33";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10209/73/MapUtils-v1.10.33-forever.zip";
      hash = "sha256-JwC3MFcXJmpk8rDgTf1rfj6wIIkPHShT7I4T54w2U90=";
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
