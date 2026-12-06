{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.13.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10068/747/ForeverLevelingBiS-v1.13.0-forever.zip";
      hash = "sha256-s2UmeFhYfuhFDjOUz2mjbf9IP48etCQ6Sh0OHLJ+bZc=";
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
