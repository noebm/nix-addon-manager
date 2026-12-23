{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-quests-shared-audio-english";
  version = "3.3.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10547/303/SpokenQuestsAudioShared-3.3.0.zip";
      hash = "sha256-gLdU7EfTst6/QuAY4NRVATaap0aumNMTFcBMYHbR3G4=";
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
