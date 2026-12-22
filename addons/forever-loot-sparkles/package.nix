{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-loot-sparkles";
  version = "2.3.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10525/423/ForeverLootSparkles-v2.3.0-forever.zip";
      hash = "sha256-RWIU0K5KcNiomMMUC6ScMheVwJyg3cD1Oq9SYFhzQPk=";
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
