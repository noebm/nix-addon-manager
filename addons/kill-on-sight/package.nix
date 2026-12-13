{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "kill-on-sight";
  version = "4.1.4";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10265/631/KillOnSight-forever-4.1.4.zip";
      hash = "sha256-8Hxdo2bdtszv/10Mx3YCtoLhmCRT83sUNWDh/3Z8RYA=";
    })
  ];

  addonDirectories = [ "KillOnSight" ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "Kill on Sight";
    description = "Hostile player and guild tracking with nearby alerts for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/kill-on-sight";
    license = lib.licenses.mit;
  };
}
