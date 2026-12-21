{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "4.0.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10483/92/LFGForever.zip";
      hash = "sha256-JIK7e8iRT3QYpbv4QWtPm6Zr40GZY14fIyXCK1OSCNQ=";
    })
  ];

  addonDirectories = [ "LFGForever" ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "LFG Forever";
    description = "Dungeon group finder with role, class and level filters for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/lfg-forever";
    license = lib.licenses.gpl3Only;
  };
}
