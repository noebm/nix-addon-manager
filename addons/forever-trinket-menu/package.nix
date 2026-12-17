{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.10.9";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10369/105/ForeverTrinketMenu-v1.10.9.zip";
      hash = "sha256-TScaSI5FH8zmJ6nNUJrB3JJAo7ByqhDHGTAPVb6zlPc=";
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
