{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-readables-audio-english";
  version = "2.6.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10627/124/SpokenReadablesAudio-2.6.1.zip";
      hash = "sha256-zxTrS/ru+Huhklapx2H3Z0/4F8IY6eArFuFRcdcGSyI=";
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
