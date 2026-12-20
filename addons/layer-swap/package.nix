{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.87";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10476/949/LayerSwap-1.14.87.zip";
      hash = "sha256-khTD3EcWtkL2PcdU+jJD5cD1kN92p9Si/NBTXJHfZ9k=";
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
