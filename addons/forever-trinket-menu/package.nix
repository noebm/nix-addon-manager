{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.10.11";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10399/765/ForeverTrinketMenu-v1.10.11.zip";
      hash = "sha256-EWwo0XNdeCMVQFv1+jZh7rFu19zwkBkTo5VcEmMhMjk=";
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
