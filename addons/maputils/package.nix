{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.9.6";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9914/327/MapUtils-v1.9.6-forever.zip";
      hash = "sha256-cpL0Qr5ra//hE1TWLevKaI0iJc98oFVAH9hI2XBjt0k=";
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
