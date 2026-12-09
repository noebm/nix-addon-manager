{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "3.5.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10145/560/LFGForever.zip";
      hash = "sha256-+iuivTBMUB4liFgwBNyMemsIV0VKPwwpq6RJdTTBg/4=";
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
