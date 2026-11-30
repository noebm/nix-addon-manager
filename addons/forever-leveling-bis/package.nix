{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.8.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9926/301/ForeverLevelingBiS-v1.8.0-forever.zip";
      hash = "sha256-jd8nl4wZZX95khW/UueC8gp+mB13+aqqnYPJR/442As=";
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
