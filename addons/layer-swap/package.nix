{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.90";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10573/519/LayerSwap-1.14.90.zip";
      hash = "sha256-tTAy4dAhw9+AZYp+G6zj14kGGOhCzHmCJsiBMl29FfY=";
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
