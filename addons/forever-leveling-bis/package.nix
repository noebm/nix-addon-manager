{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.16.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10211/488/ForeverLevelingBiS-v1.16.0-forever.zip";
      hash = "sha256-FKfCpnS+Ue8QUKp7uXPeV2lycOLNHue1uTUxbwvT+ss=";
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
