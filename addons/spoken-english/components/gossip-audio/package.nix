{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-gossip-audio-english";
  version = "3.5.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10675/303/SpokenQuestsAudioGossip-3.5.1.zip";
      hash = "sha256-UsUo4u9Mxe6nk6DSVIIpkWoqD+o386wK86b+Xt3ModI=";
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
