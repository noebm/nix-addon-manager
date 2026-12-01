{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.9.6.5";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9938/925/ForeverTrinketMenu-v1.9.6.5.zip";
      hash = "sha256-7KCURpQlknwIpINw4eSx3q++Gy4M/12QZFSVfqg6PwE=";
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
