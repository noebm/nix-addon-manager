{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.84";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10287/790/LayerSwap-1.14.84.zip";
      hash = "sha256-MydiNgWywsf+1pA960OGo5IeARAygLrjqvOYKUF1NJc=";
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
