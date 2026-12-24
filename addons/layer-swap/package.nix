{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.89";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10563/376/LayerSwap-1.14.89.zip";
      hash = "sha256-BM4lJFAOw/t1cQQiOd9wd3cFRE8TpJ0E/13Yu/l8llw=";
    })
  ];

  addonDirectories = [ "LayerSwap" ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "Layer-Swap";
    description = "One-click layer swapping and hosting for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/layer";
    license = lib.licenses.unfree;
  };
}
