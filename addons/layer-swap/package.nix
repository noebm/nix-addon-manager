{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.81";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10195/307/LayerSwap-1.14.81.zip";
      hash = "sha256-PCeGb7TUezdJqZ8DEFWljD6Su7fn6tfyppUwlJFiiC8=";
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
