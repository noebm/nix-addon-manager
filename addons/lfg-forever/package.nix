{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "3.11.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10399/490/LFGForever.zip";
      hash = "sha256-+sbtpIFYOR1ms8dZ6KPKkTW4AmTuR42Oa8RJYBLkGeA=";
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
