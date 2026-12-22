{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "gargul";
  version = "8.1.8";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10524/556/Gargul-v8.1.8-forever.zip";
      hash = "sha256-Z4vqsMTDp3uViNGEA5/AfmQbdDDHav03xyMeMHe2bRE=";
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
