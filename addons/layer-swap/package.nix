{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.71";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10038/518/LayerSwap-1.14.71.zip";
      hash = "sha256-xaybSdWbOafvvEG5ziY6Hu5rcSwRKheg09Wn+BZcuyE=";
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
