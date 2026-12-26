{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-gossip-audio-english";
  version = "3.4.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10629/628/SpokenQuestsAudioGossip-3.4.0.zip";
      hash = "sha256-dZZFVnJ82svA9iFhn5OBcx/SVepN36sRSHBvAZsKSaY=";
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
