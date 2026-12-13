{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.16.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10256/36/ForeverLevelingBiS-v1.16.2-forever.zip";
      hash = "sha256-AgqYwPHXrGbk6bWFgW269J9ASxnMgT/K7FTNODBvLR0=";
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
