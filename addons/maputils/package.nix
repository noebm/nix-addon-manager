{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.100";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10708/285/MapUtils-v1.10.100-forever.zip";
      hash = "sha256-/qvZ6If/pLw40Zy8d4qplTaH/kDQldxGspQGzU5tzhI=";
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
