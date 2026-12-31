{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.14.3";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10778/81/ForeverTrinketMenu-v1.14.3.zip";
      hash = "sha256-rpQGMI09j9CI7dI0qVcQKobirG2njGn3PEgT1j2OdqQ=";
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
