{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.80";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10124/406/LayerSwap-1.14.80.zip";
      hash = "sha256-oUAUOkZqxngnb0IzuXv5n2YTHSwhx7b76/OTuYo9xLo=";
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
