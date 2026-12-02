{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.9.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9943/819/ForeverLevelingBiS-v1.9.0-forever.zip";
      hash = "sha256-2IDGpSZsyUdhnpaaIyg/NdB+Sb739hPn+jkl0QQCkt8=";
    })
  ];

  addonDirectories = [ "ForeverLevelingBiS" ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "Forever Leveling BiS";
    description = "Best-in-slot leveling gear from quests, dungeons and crafting for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/forever-leveling-bis";
    license = lib.licenses.unfree;
  };
}
