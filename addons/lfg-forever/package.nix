{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "4.3.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10634/392/LFGForever.zip";
      hash = "sha256-ObGqSjI768w+3vpY06Z8e1DiFzwsK3OMT+Ow4DBO8DA=";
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
