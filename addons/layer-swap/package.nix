{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.91";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10581/146/LayerSwap-1.14.91.zip";
      hash = "sha256-P/9MD+vGrwoG8nlNO9MVFmT0PQzhLALs1l4btxFblIA=";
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
