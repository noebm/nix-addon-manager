{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "faster-loot";
  version = "20261202";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9965/499/FasterLoot-20261202.zip";
      hash = "sha256-Bpu+fis5BBurx9UhdUPrJPpMryKqmzzoIgWCtdYQ4tI=";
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
