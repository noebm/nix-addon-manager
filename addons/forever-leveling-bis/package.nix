{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.19.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10414/467/ForeverLevelingBiS-v1.19.1-forever.zip";
      hash = "sha256-SgExaBJ7h+W7OcI/FNfjpX3YboeS57XV+++dkppv6qc=";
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
