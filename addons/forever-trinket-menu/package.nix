{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.10.8";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10340/648/ForeverTrinketMenu-v1.10.8.zip";
      hash = "sha256-GLhc/yu4zVGs6Pzdwc3w9mJCynj7pZKRb5OmFtMAB3E=";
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
