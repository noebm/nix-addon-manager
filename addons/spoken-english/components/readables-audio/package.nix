{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-readables-audio-english";
  version = "2.6.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10547/875/SpokenReadablesAudio-2.6.0.zip";
      hash = "sha256-HRijn3lD/HCPLbbYPwesrACXwTl7kzfwvnYkqrusapc=";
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
