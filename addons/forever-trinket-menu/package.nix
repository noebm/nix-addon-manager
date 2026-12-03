{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.9.9";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9980/782/ForeverTrinketMenu-v1.9.9.zip";
      hash = "sha256-hZ9R2owq6dZd3al4PKK6dSQotf6mrYlOmEw+of50zaM=";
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
