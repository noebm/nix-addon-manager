{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "2.11.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9975/802/LFGForever.zip";
      hash = "sha256-xranbz8NamcsFXLwd1+0J3Vwu0kNUUSdUVqg2X4G8dw=";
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
