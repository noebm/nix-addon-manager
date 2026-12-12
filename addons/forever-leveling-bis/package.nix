{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.16.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10227/948/ForeverLevelingBiS-v1.16.1-forever.zip";
      hash = "sha256-9VMJyfHrV5qysi+JFBxFAYjNZt8tMUFEwlyiMOG+MLk=";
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
