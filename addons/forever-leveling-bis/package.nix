{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.14.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10119/648/ForeverLevelingBiS-v1.14.0-forever.zip";
      hash = "sha256-8M6TRUrBC72GTCwLohNUXpWB2whJG1lgK94kXMymeHU=";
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
