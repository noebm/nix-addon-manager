{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "gargul";
  version = "8.1.9";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10559/297/Gargul-v8.1.9-forever.zip";
      hash = "sha256-GG+f4dIzkko2XuUSdqLWEOtQIBir+CE2zPPvMv9s2/0=";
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
