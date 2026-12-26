{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-quests-shared-audio-english";
  version = "3.4.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10629/629/SpokenQuestsAudioShared-3.4.0.zip";
      hash = "sha256-KE+2c5d4hZUWCPkZwtRlWDQw3BFCmx7CgQQ4+Cd5JbE=";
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
