{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.6";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10066/789/MapUtils-v1.10.6-forever.zip";
      hash = "sha256-me3zZxK9Mkv7z6SlLbKuIkWo/aKRw4GL7wD18EOBlrw=";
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
