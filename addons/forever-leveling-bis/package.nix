{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.7.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9883/684/ForeverLevelingBiS-v1.7.2-forever.zip";
      hash = "sha256-Te4j6DTbmuWmXxhoOZc0U6iada6Npv3Q7ekgjC92F58=";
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
