{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.9.3";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9873/354/MapUtils-v1.9.3-forever.zip";
      hash = "sha256-qlHAUoljfXyE573IKEF+lSm4tvMdsahaJC6hRaid/88=";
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
