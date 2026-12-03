{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "angleur";
  version = "Angleur Forever 2.9.83";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9967/589/Angleur-2.9.83.zip";
      hash = "sha256-ni7vTS3Yme1KBoz8b7DYGyU9k2rYJ4AfBK6ivtKejGo=";
    })
  ];

  addonDirectories = [ "Angleur" ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "Angleur";
    description = "One-button fishing and automatic fishing gear for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/angleur";
    license = lib.licenses.unfree;
  };
}
