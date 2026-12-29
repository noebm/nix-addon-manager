{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "gargul";
  version = "9.0.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10705/672/Gargul-v9.0.0-forever.zip";
      hash = "sha256-/8xwn8GTbiu18eNYLUpkKIAZC7DpoLIJh8ojipr6HG4=";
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
