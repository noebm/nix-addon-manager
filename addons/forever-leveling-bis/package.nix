{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.24.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10818/729/ForeverLevelingBiS-v1.24.2-forever.zip";
      hash = "sha256-IDHVh/dbO8D2bacvp2jCz0+87HzkFlD+jhgsOIMVYXs=";
    })
  ];

  addonDirectories = [
      "ForeverLevelingBiS"
      "ForeverLevelingBiS_Auction"
    ];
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
