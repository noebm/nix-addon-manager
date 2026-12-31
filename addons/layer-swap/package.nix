{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.93";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10754/215/LayerSwap-1.14.93.zip";
      hash = "sha256-DDZHCPXQlj4pWjPV5gmS0b322rumONC2CtjuZYhKdHs=";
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
