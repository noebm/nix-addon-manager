{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "faster-loot";
  version = "20261129";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9887/749/FasterLoot-20261129.zip";
      hash = "sha256-85kfj9E/5jrfhsnbe9YAJy3Sq/0Wdxbf0rslJDe27jc=";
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
