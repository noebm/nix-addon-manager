{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-places-audio-english";
  version = "2.3.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10627/91/SpokenPlacesAudio-2.3.1.zip";
      hash = "sha256-0yInpgvR4oL/VOzuzw4klCehp/GcYOVwUeKqelUa62w=";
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
