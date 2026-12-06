{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.74";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10085/114/LayerSwap-1.14.74.zip";
      hash = "sha256-O5agTOQdT05oFoXgwQJ38hJ6SEfudXf3MkHdG4+Yfas=";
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
