{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "kill-on-sight";
  version = "4.1.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10002/186/KillOnSight-forever-4.1.0.zip";
      hash = "sha256-+Fb2LKYTCVOULmjc4GNyLVW/yuJfOK/xB1klKqiDR4E=";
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
