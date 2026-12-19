{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-gossip-audio-english";
  version = "3.0.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/9929/799/SpokenQuestsAudioGossip-3.0.0.zip";
      hash = "sha256-udbCGC8hNs0wsaycXeP5qnt8HFZPVJJc30xo3md/VcI=";
    })
  ];

  addonDirectories = [
    "SpokenQuestsAudioGossip"
  ];

  meta = {
    description = "Spoken English gossip audio";
    homepage = "https://www.curseforge.com/wow/addons/spoken-audio-gossip";
    license = lib.licenses.unfree;
  };
}
