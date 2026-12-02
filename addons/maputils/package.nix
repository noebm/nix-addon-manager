{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "maputils";
  version = "1.9.13";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9958/856/MapUtils-v1.9.13-forever.zip";
      hash = "sha256-H4ctCiMOYpv72E7afPBcrnxsLaZDk20ZclkuW2Lq8qI=";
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
