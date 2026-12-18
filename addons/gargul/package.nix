{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "gargul";
  version = "8.1.7";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10413/799/Gargul-v8.1.7-forever.zip";
      hash = "sha256-exi3REk6z0QL97BdKDLfc/1Igm6QpvG82pgpjOWuK/g=";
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
