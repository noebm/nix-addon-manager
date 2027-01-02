{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "kill-on-sight";
  version = "4.2.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10810/1/KillOnSight-forever-4.2.0.zip";
      hash = "sha256-m1UcP1M3ycdkS0G9YhLeqZfmFN+5XlG8k/Njzb4+X6o=";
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
