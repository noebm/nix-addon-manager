{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "faster-loot";
  version = "20261207";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10115/174/FasterLoot-20261207.zip";
      hash = "sha256-OiiwGcQsopbhYqSjDZs+01hZeZz6LG4O3fTHcA+/Bps=";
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
