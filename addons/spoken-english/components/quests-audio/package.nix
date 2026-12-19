{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-quests-audio-english";
  version = "3.0.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9929/720/SpokenQuestsAudioAlliance-3.0.0.zip";
      hash = "sha256-epwHsAqQWCBq2HKRtycSoXoLb66nP21ri+zn0g+CZD4=";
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
