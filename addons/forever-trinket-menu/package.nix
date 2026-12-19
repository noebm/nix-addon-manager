{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.10.15";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10452/431/ForeverTrinketMenu-v1.10.15.zip";
      hash = "sha256-bIMBH2Sw9MnrRgW4ML+8glSwLCusYDYQ0CIG+M6aPPE=";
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
