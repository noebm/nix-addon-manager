{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.73";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10074/564/LayerSwap-1.14.73.zip";
      hash = "sha256-7oUJvUyNzUWLFuxDen51lEAh8JZRBhCSr2PlVyfSUuI=";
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
