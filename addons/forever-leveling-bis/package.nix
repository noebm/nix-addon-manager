{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.24.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10753/649/ForeverLevelingBiS-v1.24.0-forever.zip";
      hash = "sha256-i7D0soBFo7iw4Zldn6GpngqRXeIshrKNsfQ0TtNsJWU=";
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
