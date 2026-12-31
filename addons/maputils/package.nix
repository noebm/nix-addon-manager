{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.10.108";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10768/950/MapUtils-v1.10.108-forever.zip";
      hash = "sha256-7aqKZU2joiFXdhIQ4K8tA8oYqPoEFIMn7E33TpfkjkE=";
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
