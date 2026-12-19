{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-bosses-audio-english";
  version = "1.0.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9602/799/SpokenBossesAudio-1.0.1.zip";
      hash = "sha256-gwu4xyrtGF/uhtkPIhThXDCXa0u9hqJycsw/uMVv7m4=";
    })
  ];

  addonDirectories = [
    "SpokenBossesAudio"
  ];

  meta = {
    description = "Spoken English bosses audio";
    homepage = "https://www.curseforge.com/wow/addons/spoken-audio-bosses";
    license = lib.licenses.unfree;
  };
}
