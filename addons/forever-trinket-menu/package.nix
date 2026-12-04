{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.9.11";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10026/302/ForeverTrinketMenu-v1.9.11.zip";
      hash = "sha256-VyMcFDXINIYqtVXVMnGv5hQdcU/0abhJewFvEyd5GPQ=";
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
