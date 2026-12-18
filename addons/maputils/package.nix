{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.65";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10413/628/MapUtils-v1.10.65-forever.zip";
      hash = "sha256-lUvHgfbrgkiDpKvEhAo0OJJ0acmhZ4pVI7IZSQAOWjo=";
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
