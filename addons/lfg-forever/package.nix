{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "lfg-forever";
  version = "3.10.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10365/431/LFGForever.zip";
      hash = "sha256-Edvnw6IskF9pN65siWPlyzV9CryoDciMzzf59lQHx/s=";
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
