{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "3.8.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10287/131/LFGForever.zip";
      hash = "sha256-oPyV1+7yk/qLRlSO5G/clbp/N/uY3CtIIXaJcbVjyj8=";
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
