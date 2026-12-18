{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.63";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10398/570/MapUtils-v1.10.63-forever.zip";
      hash = "sha256-uFVA+BBunJrcuEx/AyOtlCtdaVn5cXQdmbQME76DKf0=";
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
