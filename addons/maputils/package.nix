{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.106";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10747/634/MapUtils-v1.10.106-forever.zip";
      hash = "sha256-iH80IQV1tym3UlrPZagjtvfA9TLULOtDLeJXjNiYCII=";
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
