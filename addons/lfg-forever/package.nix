{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "4.4.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10665/200/LFGForever.zip";
      hash = "sha256-38xjTmTyKcTG6UAiN1c7FGlWmiFgpgExwmT1J32a6H0=";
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
