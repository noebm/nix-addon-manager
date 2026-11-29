{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.9.5";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9917/272/ForeverTrinketMenu-v1.9.5.zip";
      hash = "sha256-1xMyJ2NFmcREYaedL+uiQtn01M+UnRATp80c5yUb0CY=";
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
