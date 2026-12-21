{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.21.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10492/816/ForeverLevelingBiS-v1.21.0-forever.zip";
      hash = "sha256-0xlhEFlXLF5Bar0Ki2x1slDwxcOQ8lPLiLPpc6HF0to=";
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
