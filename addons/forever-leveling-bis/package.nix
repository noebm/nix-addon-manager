{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.22.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10511/712/ForeverLevelingBiS-v1.22.0-forever.zip";
      hash = "sha256-OM5DL5zEu/an0Cj+A1IM+hBw3yRQyuTpsHttq4BLg4I=";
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
