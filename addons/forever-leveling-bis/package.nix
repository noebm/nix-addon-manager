{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.23.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10689/984/ForeverLevelingBiS-v1.23.0-forever.zip";
      hash = "sha256-Z7l70JtJHLU+th+znAX5Be0SqLwjC61yO5LwySUIP/8=";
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
