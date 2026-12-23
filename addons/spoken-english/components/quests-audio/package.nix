{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-quests-audio-english";
  version = "3.3.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10547/426/SpokenQuestsAudioAlliance-3.3.0.zip";
      hash = "sha256-3fzVQq8UHwsP0J/w+R2IPyiPNKI7BQftyUG3DSk/4zw=";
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
