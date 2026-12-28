{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-quests-shared-audio-english";
  version = "3.5.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10675/297/SpokenQuestsAudioShared-3.5.1.zip";
      hash = "sha256-DVKrURdSqcUq9NTnrHQQNWzBg9bYseY59/rmFzmArPI=";
    })
  ];

  addonDirectories = [
    "SpokenQuestsAudioShared"
  ];

  meta = {
    description = "Spoken English shared audio";
    homepage = "https://www.curseforge.com/wow/addons/spoken-audio-quests-shared";
    license = lib.licenses.unfree;
  };
}
