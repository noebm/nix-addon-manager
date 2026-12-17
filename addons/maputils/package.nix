{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.60";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10391/712/MapUtils-1.10.60-forever.zip";
      hash = "sha256-CfFGiuCl3bAR7+NYtF8Vi7ZQx176KTyqlh0awyP9CiQ=";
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
