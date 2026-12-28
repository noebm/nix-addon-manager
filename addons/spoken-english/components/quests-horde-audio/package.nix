{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-quests-horde-audio-english";
  version = "3.5.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10675/267/SpokenQuestsAudioHorde-3.5.1.zip";
      hash = "sha256-lzBLQqFMecXTHRzMfRc83WCYo40yqtL/gnQEpyLB/FU=";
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
