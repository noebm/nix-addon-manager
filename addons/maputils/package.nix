{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.103";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10724/849/MapUtils-v1.10.103-forever.zip";
      hash = "sha256-auAzCoJZOq417CkStpNA/e12NWzMwZSMXuQ7tN+IoLo=";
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
