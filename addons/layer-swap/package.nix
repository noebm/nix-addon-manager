{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.86";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10451/146/LayerSwap-1.14.86.zip";
      hash = "sha256-+iHSlXVBuVWvbYJKJYihV82o2uQ7EhBDJ1NJ7W4jr4U=";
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
