{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "forever-leveling-bis";
  version = "1.22.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10659/941/ForeverLevelingBiS-v1.22.1-forever.zip";
      hash = "sha256-fvE4LF7GTFSE9vNRaU/Otjxxq1nZGkF38dVAcl5y0Nk=";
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
