{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spoken-gossip-audio-english";
  version = "3.3.0";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10547/439/SpokenQuestsAudioGossip-3.3.0.zip";
      hash = "sha256-Z+hO3goWfMrjAOfAdS+2JQ7TbQL68r+N+j8Oqz7vjME=";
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
