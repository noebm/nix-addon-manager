{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-readables-audio-english";
  version = "2.4.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9763/877/SpokenReadablesAudio-2.4.2.zip";
      hash = "sha256-S18vjlXA+Ubyd/UDgaIePe6Uyuj50cePBIICHSA33a4=";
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
