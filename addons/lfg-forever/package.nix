{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "3.6.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10168/475/LFGForever.zip";
      hash = "sha256-MBf9M4Oue3pmZkrWgBiogVABBYRd/zaWKEuk4EdL7KE=";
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
