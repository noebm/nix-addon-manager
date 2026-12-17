{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.18.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10364/732/ForeverLevelingBiS-v1.18.2-forever.zip";
      hash = "sha256-tM0qo+gwdjhj8hSzDK1fQAg6JroVNVY25wZuxL7e5mU=";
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
