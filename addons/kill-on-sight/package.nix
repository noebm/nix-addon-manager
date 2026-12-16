{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "kill-on-sight";
  version = "4.1.7";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10350/980/KillOnSight-forever-4.1.7.zip";
      hash = "sha256-+kSgkj0CshtTVY7UrvzYV6CIVSzRhzpVSUdKmlbIYwg=";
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
