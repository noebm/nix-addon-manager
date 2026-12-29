{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.14.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10694/612/ForeverTrinketMenu-v1.14.1.zip";
      hash = "sha256-61txu8/Nk9sSWLC2VfyZaQbmXKSFbXgYnP228IEv1c0=";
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
