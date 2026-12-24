{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "4.2.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10567/365/LFGForever.zip";
      hash = "sha256-+TB8SyZFyc2PFMaIBruwufgA69QA2OrVGwh9FdV+XgY=";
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
