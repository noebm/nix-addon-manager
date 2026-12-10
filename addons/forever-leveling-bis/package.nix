{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.15.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10194/915/ForeverLevelingBiS-v1.15.1-forever.zip";
      hash = "sha256-Hw88mL0NT35+0P8PCTyfdWx4DjN6wh8qQfPBNCi17aQ=";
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
