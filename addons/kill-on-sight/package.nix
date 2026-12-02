{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "kill-on-sight";
  version = "4.0.7";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9931/123/KillOnSight-forever-4.0.7.zip";
      hash = "sha256-A5HPRtRU2OyZV70u4Zte3eBLzXsH9RCAYUaM2m1oHhg=";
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
