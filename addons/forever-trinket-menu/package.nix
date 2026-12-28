{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.14.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10668/740/ForeverTrinketMenu-v1.14.0.zip";
      hash = "sha256-CL7/tYSrS2+uItdEFYloWGtRpDtRKjv3/PjnwOxl3mQ=";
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
