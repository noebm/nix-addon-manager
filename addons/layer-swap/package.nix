{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.83";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10213/889/LayerSwap-1.14.83.zip";
      hash = "sha256-NGkJoLfF1tuPvnWYAOHr9vpguRdl62GGuVVSpDJjEr0=";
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
