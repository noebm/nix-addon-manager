{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-quests-horde-audio-english";
  version = "3.0.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9929/723/SpokenQuestsAudioHorde-3.0.0.zip";
      hash = "sha256-ki7/6TDJE9Lo4fzg5WF16f/k18Pbo/fz3Riv5/hauBA=";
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
