{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "3.7.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10184/256/LFGForever.zip";
      hash = "sha256-TfYjvBDL8y7fM++y3O1uAz3MkyU0H8/dUu9FssQZSHY=";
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
