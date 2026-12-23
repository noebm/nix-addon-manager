{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-bosses-audio-english";
  version = "1.2.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10547/844/SpokenBossesAudio-1.2.0.zip";
      hash = "sha256-8Y/CIT6XfzreLQRk/InaEbBjixMlGz8EzpO0N82RN+0=";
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
