{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.79";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10513/178/MapUtils-v1.10.79-forever.zip";
      hash = "sha256-/q+gYebER7++kVl96GIhdAdjHHCrF22O/MYk7dpUXkA=";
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
