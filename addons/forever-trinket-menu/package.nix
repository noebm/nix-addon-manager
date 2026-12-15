{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.10.7";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10317/162/ForeverTrinketMenu-v1.10.7.zip";
      hash = "sha256-CSYkviBpfPV42Bheele7aR+OwQoztmOPIkHUQi4z91w=";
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
