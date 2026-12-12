{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.10.4";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10241/19/ForeverTrinketMenu-v1.10.4.zip";
      hash = "sha256-E6FfXFQ3wASDXFfoxgnyXqyZKVYO9TrIwsxCEonUkOA=";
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
