{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.9.8";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9959/952/ForeverTrinketMenu-v1.9.8.zip";
      hash = "sha256-9ukqI9MA2PfdH6DeICc68g4MBGBcWC+qcQkZifC5WPs=";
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
