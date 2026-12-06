{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.8";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10072/806/MapUtils-1.10.8-forever.zip";
      hash = "sha256-WHzDw370tsTdLoygyg/btRoVxVNQGFu26Riqkf1G/Lg=";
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
