{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.15.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10172/169/ForeverLevelingBiS-v1.15.0-forever.zip";
      hash = "sha256-ebEyyI0wl47ieOHdxThAg2/JJ8nJP7wgJeXeNelFPWA=";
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
