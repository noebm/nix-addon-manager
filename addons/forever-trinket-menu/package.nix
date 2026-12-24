{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.11.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10581/171/ForeverTrinketMenu-v1.11.2.zip";
      hash = "sha256-kR57+FXXcigLo4OVIwxDzZT0GAaAlL/sdlCy7LNbcPE=";
    })
  ];

  addonDirectories = [ "ForeverTrinketMenu" ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "Forever Trinket Menu";
    description = "Quick trinket swapping, combat queue and auto-rotation for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/forever-trinket-menu";
    license = lib.licenses.mit;
  };
}
