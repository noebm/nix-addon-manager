{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.11.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10567/155/ForeverTrinketMenu-v1.11.1.zip";
      hash = "sha256-NjAgAU5fx3QSzb7TwugkODTtdpMuwH5eVgc+g0LOdMI=";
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
