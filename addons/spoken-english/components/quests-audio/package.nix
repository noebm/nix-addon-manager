{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-quests-audio-english";
  version = "3.4.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10626/997/SpokenQuestsAudioAlliance-3.4.0.zip";
      hash = "sha256-rZh7X9wmgUoqPkU1jq92srpgk5qf/5cXwIpWrTPfX+c=";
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
