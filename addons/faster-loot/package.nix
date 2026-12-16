{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "faster-loot";
  version = "20261216";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10352/34/FasterLoot-20261216.zip";
      hash = "sha256-VTeMn3GqQdhhzUAE2fAKDwqrXy27Smt32pACEiDmHgQ=";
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
