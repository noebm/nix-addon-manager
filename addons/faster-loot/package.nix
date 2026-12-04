{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "faster-loot";
  version = "20261204-1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10030/841/FasterLoot-20261204-1.zip";
      hash = "sha256-hnqyPGexAwg5lCt02iTSh4BJnwWQmeOGSumH7oQ6xnI=";
    })
  ];

  addonDirectories = [ "FasterLoot" ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "Faster Loot";
    description = "Instant looting of mobs and containers for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/faster-loot";
    license = lib.licenses.unfree;
  };
}
