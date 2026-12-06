{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.9.14";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10068/870/ForeverTrinketMenu-v1.9.14.zip";
      hash = "sha256-9ghflPP5Z8mYf0imSYrwPRtotQ2SXMFo2cDJd8Dgi/U=";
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
