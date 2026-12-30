{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.14.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10737/486/ForeverTrinketMenu-v1.14.2.zip";
      hash = "sha256-JMO2Kal0zhiwFXTL8AkmmDCZEGTxbVeG4Vf6mcRaBnI=";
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
