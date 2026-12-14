{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "kill-on-sight";
  version = "4.1.5";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10295/329/KillOnSight-forever-4.1.5.zip";
      hash = "sha256-kDwcxNE5ve/1i8Vw1scPoTZveauzLx6bmnQW7g9kdmg=";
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
