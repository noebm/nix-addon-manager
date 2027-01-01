{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "gargul";
  version = "9.0.3";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10801/412/Gargul-v9.0.3-forever.zip";
      hash = "sha256-4d5fCCnk2HRAvJWP/RT1PoD4YmOuJ1x0pXgyYP8UKro=";
    })
  ];

  addonDirectories = [
    "Gargul"
    "Gargul_ItemData"
  ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  passthru.mainAddon = "Gargul";

  meta = {
    displayName = "Gargul";
    description = "Loot management with GDKP, soft reserves, loot council and auto looting for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/gargul";
    license = lib.licenses.unfree;
  };
}
