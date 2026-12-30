{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "4.6.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10750/184/LFGForever.zip";
      hash = "sha256-vOR3hlq/726zbp3wQZB8ceRL++GfdylIIRi1MZQbt/o=";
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
