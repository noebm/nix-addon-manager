{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.10.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9971/675/ForeverLevelingBiS-v1.10.1-forever.zip";
      hash = "sha256-eu7oJEt0+jnMCbUuaA550PdKdXBr9049tyDp4mozwIg=";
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
