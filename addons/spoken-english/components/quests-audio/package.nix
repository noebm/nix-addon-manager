{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-quests-audio-english";
  version = "3.5.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10675/256/SpokenQuestsAudioAlliance-3.5.1.zip";
      hash = "sha256-vBtYgsSzMhkprmyusedg4PWbDDkkFukNg7nTMs0fAxs=";
    })
  ];

  addonDirectories = [
    "SpokenQuestsAudioAlliance"
  ];

  meta = {
    description = "Spoken English quest (Alliance) audio";
    homepage = "https://www.curseforge.com/wow/addons/spoken-audio-quests-alliance";
    license = lib.licenses.unfree;
  };
}
