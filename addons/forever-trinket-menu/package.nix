{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.10.5";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10281/514/ForeverTrinketMenu-v1.10.5.zip";
      hash = "sha256-wEVDbUZog2LEukyz2U2geMpHpGegrI+3U5F2MZwoxOw=";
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
