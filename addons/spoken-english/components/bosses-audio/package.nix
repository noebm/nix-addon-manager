{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-bosses-audio-english";
  version = "1.0.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9417/331/SpokenBossesAudio-1.0.0.zip";
      hash = "sha256-IHAdvwjNiI7qWGhRHf8B90IegabVzU9hZAim18uBkAc=";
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
