{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.11.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10517/25/ForeverTrinketMenu-v1.11.0.zip";
      hash = "sha256-Jplr3ayExRvx4UQw/x2rtkftlR1AR9RWlNC+MSad6+o=";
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
