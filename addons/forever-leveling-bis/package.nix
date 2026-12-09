{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.14.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10155/633/ForeverLevelingBiS-v1.14.1-forever.zip";
      hash = "sha256-U49IAgiyX14R+PqjfbIKbShyocPi3IEBmpiP1KgshH0=";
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
