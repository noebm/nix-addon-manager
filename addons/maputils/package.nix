{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.15";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10123/342/MapUtils-v1.10.15-forever.zip";
      hash = "sha256-+sL36A7pczX0gM8i4F9maVpMxMrFmr/1AAo0bC1P/nU=";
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
