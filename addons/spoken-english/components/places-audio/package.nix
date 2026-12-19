{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-places-audio-english";
  version = "2.1.3";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9929/727/SpokenPlacesAudio-2.1.3.zip";
      hash = "sha256-Qpm+jpuLWG1andIasXNACoFC6XCc2N7fKGPez4mKm/U=";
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
