{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.10.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10181/438/ForeverTrinketMenu-v1.10.2.zip";
      hash = "sha256-tawKStJ2qDsTu5Zcnzm/PzHOt8BM7rem+0+m5PafvxE=";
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
