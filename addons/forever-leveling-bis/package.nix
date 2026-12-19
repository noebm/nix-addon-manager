{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.20.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10430/210/ForeverLevelingBiS-v1.20.0-forever.zip";
      hash = "sha256-zTlAQ9U5O6/9QduHk4du9OJIKLborFjrXmQy5Llf8dQ=";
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
