{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.13.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10614/808/ForeverTrinketMenu-v1.13.0.zip";
      hash = "sha256-26px4FY4ActKAmaQIBGqkvwd0znt/9GskzoTY3lLgwk=";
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
