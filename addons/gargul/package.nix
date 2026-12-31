{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "gargul";
  version = "9.0.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10769/632/Gargul-v9.0.2-forever.zip";
      hash = "sha256-0x/Asvf5sv/ZUU87+Jm5CrLCG6fho6r0vMkDoUoLP6Y=";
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
