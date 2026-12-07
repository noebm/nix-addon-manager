{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.11";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10103/801/MapUtils-v1.10.11-forever.zip";
      hash = "sha256-IH7YoOYgUpE3qdBRjKlYwDvRFQyWDQVCKni5aa5niyc=";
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
