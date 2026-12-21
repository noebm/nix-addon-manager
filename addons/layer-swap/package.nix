{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.88";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10499/688/LayerSwap-1.14.88.zip";
      hash = "sha256-dzcUPZ8QQFJuUT+essYDsZxW4MtQ/Cw0Dwz+VbiUQoA=";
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
