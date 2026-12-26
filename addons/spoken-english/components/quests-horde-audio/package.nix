{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-quests-horde-audio-english";
  version = "3.4.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10627/60/SpokenQuestsAudioHorde-3.4.0.zip";
      hash = "sha256-mkfIQje3iRfZLkS7YUXqAgdsL2MdPoFD98fy8dV87mI=";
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
