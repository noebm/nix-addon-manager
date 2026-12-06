{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-loot-sparkles";
  version = "2.2.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10031/239/ForeverLootSparkles-v2.2.0-forever.zip";
      hash = "sha256-tUbkawvBxwxr/VBmePGsfoL+G+iBTgrrqdBtf6xDeuw=";
    })
  ];

  addonDirectories = [ "ForeverLootSparkles" ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "Forever Loot Sparkles";
    description = "Keeps quest item loot sparkles enabled after graphics changes for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/forever-loot-sparkles";
    license = lib.licenses.gpl3Plus;
  };
}
