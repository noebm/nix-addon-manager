{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.9.3";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9882/222/ForeverTrinketMenu-v1.9.3.zip";
      hash = "sha256-gPREumDm03pgFMNeyHgrxO57WDZGa0obOKkYo3ImvhQ=";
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
