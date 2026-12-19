{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-quests-shared-audio-english";
  version = "3.0.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9929/789/SpokenQuestsAudioShared-3.0.0.zip";
      hash = "sha256-iPgaY3d/HaAVRCfIKdxG5xe9YVgtsTQ0Q3yOOXirIDY=";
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
