{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "angleur";
  version = "Angleur Forever 2.9.85";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10174/49/Angleur-2.9.85.zip";
      hash = "sha256-alrmVgtbie7vYuKjAUIffChSMRXBEcWUmzqa/ivS0cg=";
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
