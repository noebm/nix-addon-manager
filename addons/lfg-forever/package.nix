{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "4.5.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10714/786/LFGForever.zip";
      hash = "sha256-KtIAVv2IsKW/qI2ucV2HQV4xPrYOz8orwP9Wl2r0yhQ=";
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
