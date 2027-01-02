{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "4.8.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10813/520/LFGForever.zip";
      hash = "sha256-cMx9l2ORcOWNQ+VOP6d06A+FhqAYa565G99csHRdpg8=";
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
