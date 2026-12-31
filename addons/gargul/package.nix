{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "gargul";
  version = "9.0.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10753/845/Gargul-v9.0.1-forever.zip";
      hash = "sha256-x532HqzdWyGNntMMvWnWtaYqwLTRJn9auH0dGpBS3BE=";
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
