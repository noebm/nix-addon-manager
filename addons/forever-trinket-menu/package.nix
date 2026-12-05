{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.9.13";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10050/824/ForeverTrinketMenu-v1.9.13.zip";
      hash = "sha256-fe2ZMgeik+NfJo5izk2xv2RaXLOHB7B+0h3XnDe/7Po=";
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
