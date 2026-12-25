{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.12.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10602/649/ForeverTrinketMenu-v1.12.0.zip";
      hash = "sha256-0Ur+b9u6rvU1m2NunAVHW53wXqp2eu6FT+0N0F5adSo=";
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
