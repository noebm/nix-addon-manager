{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-quests-horde-audio-english";
  version = "3.3.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10547/402/SpokenQuestsAudioHorde-3.3.0.zip";
      hash = "sha256-1luLsIFGWK+U4CkyCnQWUmjKQ/3qNFsmb4zKUYSjuNQ=";
    })
  ];

  addonDirectories = [
    "SpokenQuestsAudioHorde"
  ];

  meta = {
    description = "Spoken English horde audio";
    homepage = "https://www.curseforge.com/wow/addons/spoken-audio-quests-horde";
    license = lib.licenses.unfree;
  };
}
