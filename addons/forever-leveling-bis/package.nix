{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.24.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10789/627/ForeverLevelingBiS-v1.24.1-forever.zip";
      hash = "sha256-xK8vFQ5XcnWnYqkiBPwJl3Y2p3eHiBEDsVuOZtk+62k=";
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
