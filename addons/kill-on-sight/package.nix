{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "kill-on-sight";
  version = "4.0.5";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9832/179/KillOnSight-forever-4.0.5.zip";
      hash = "sha256-/Ol7L5q2THuj30w8Q6L8f9Kh1BYA2Qt0qFzqBc87ltM=";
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
