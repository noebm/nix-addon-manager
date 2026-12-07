{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.9.15";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10101/524/ForeverTrinketMenu-v1.9.15.zip";
      hash = "sha256-HMvja+m5eGDZzqZXg1WN6i648E/XvSGEuWzR1oDFNus=";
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
