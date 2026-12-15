{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "3.9.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10317/860/LFGForever.zip";
      hash = "sha256-7fA8JTxtHoX9v7xy08TVDyxfSr1+E7mVlMR4x2jRSmQ=";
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
