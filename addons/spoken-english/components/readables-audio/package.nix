{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-readables-audio-english";
  version = "2.6.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10675/281/SpokenReadablesAudio-2.6.2.zip";
      hash = "sha256-1MvTW3/Y5MtPaBddn8iFhhSkwDnmS/wuo3GkeSvnkq8=";
    })
  ];

  addonDirectories = [
    "SpokenReadablesAudio"
  ];

  meta = {
    description = "Spoken English readables audio";
    homepage = "https://www.curseforge.com/wow/addons/spoken-audio-readables";
    license = lib.licenses.unfree;
  };
}
