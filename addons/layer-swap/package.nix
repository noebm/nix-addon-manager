{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "layer-swap";
  version = "1.14.85";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10395/814/LayerSwap-1.14.85.zip";
      hash = "sha256-IJkcTn3bg7qRztXyhAZfO0GakQHymr/fqhR6S1g02gk=";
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
