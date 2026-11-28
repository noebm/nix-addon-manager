{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.9.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9873/814/ForeverTrinketMenu-v1.9.2.zip";
      hash = "sha256-rlGP+/k/zl1p30c6F+88oN/1OcvyG7oT4s241AnCSUs=";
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
