{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "4.1.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10531/169/LFGForever.zip";
      hash = "sha256-reCdz3HLqaUelBU8lKnZU2jyD6jd3y1jJC6XkVMrwdk=";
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
