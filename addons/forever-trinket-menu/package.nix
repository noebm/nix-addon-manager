{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.10.3";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10207/446/ForeverTrinketMenu-v1.10.3.zip";
      hash = "sha256-4sBOothh0o4qqTy/gZDGBrjLZz1+3L8LJJQE/3Sy2C0=";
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
