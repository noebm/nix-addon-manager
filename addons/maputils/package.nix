{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.73";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10480/106/MapUtils-v1.10.73-forever.zip";
      hash = "sha256-Nk0COOb1It7IY25ibiP1fcAl4pG5oNxv1M1a1anfrzA=";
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
