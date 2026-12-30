{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.23.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10717/816/ForeverLevelingBiS-v1.23.1-forever.zip";
      hash = "sha256-LnOkBWDmzQ/wMzEK/0Ak8WvlkwmxQtimfxtZgqdNS70=";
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
