{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.17.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10293/182/ForeverLevelingBiS-v1.17.0-forever.zip";
      hash = "sha256-KLazvH+mhmE9/k0ydo1BcwHr7rDIY/8ZhPYLuMATyik=";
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
