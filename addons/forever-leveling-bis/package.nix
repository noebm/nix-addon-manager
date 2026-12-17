{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.19.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10388/490/ForeverLevelingBiS-v1.19.0-forever.zip";
      hash = "sha256-Zk/j/qh1xgBdF0ry5cOD9v/HbZh6YaUyeI08CCaWEiQ=";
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
