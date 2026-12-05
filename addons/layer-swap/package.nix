{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.72";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10054/217/LayerSwap-1.14.72.zip";
      hash = "sha256-WTgfx4zxwMewZcxRBJ9O1GVe6fOXTi/abBmJSkCx80s=";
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
