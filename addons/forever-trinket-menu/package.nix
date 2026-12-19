{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-trinket-menu";
  version = "1.10.13";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10430/320/ForeverTrinketMenu-v1.10.13.zip";
      hash = "sha256-GTe4vcNvKcoY8xzhIsWnbPJmqPpzzUtlfg+YDkh6lIU=";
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
