{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.92";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10651/745/LayerSwap-1.14.92.zip";
      hash = "sha256-9XPj802Qu/gUZe5AZP9JZ8RuL9GlNPM7xVlmhHr8tPI=";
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
