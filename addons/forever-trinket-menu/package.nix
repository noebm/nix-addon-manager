{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.10.16";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10502/769/ForeverTrinketMenu-v1.10.16.zip";
      hash = "sha256-hYpZ/H4ZEBLRWf2Wli6K5KHoRDMXhuhtgY+ulQcl2u0=";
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
