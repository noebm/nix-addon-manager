{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-places-audio-english";
  version = "2.3.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10547/824/SpokenPlacesAudio-2.3.0.zip";
      hash = "sha256-rM+hNCQh28bfvCfg/U0ZYXtMCh5UG5qfEhDiGzHYOCA=";
    })
  ];

  addonDirectories = [
    "SpokenPlacesAudio"
  ];

  meta = {
    description = "Spoken English places audio";
    homepage = "https://www.curseforge.com/wow/addons/spoken-audio-places";
    license = lib.licenses.unfree;
  };
}
