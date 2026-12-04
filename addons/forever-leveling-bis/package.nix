{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.12.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10033/286/ForeverLevelingBiS-v1.12.1-forever.zip";
      hash = "sha256-LCr99Q56JP3fxQHhcEzBg51rDIyjJFWpWlNqgcZevcY=";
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
