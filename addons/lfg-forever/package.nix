{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "3.12.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10426/660/LFGForever.zip";
      hash = "sha256-0sFrLql3ZRzw7gM16JmbwonLC/o31Miq7rd5tPg1UNY=";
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
