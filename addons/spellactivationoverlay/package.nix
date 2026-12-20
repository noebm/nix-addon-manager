{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spellactivationoverlay";
  version = "3.2.4";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10465/483/SpellActivationOverlay-3.2.4-forever.zip";
      hash = "sha256-7YPXK45atqRDHPYeDRxg24v4gfvjSbWYLG1LtNo88Zk=";
    })
  ];

  addonDirectories = [ "SpellActivationOverlay" ];
  gameCompatibility = {
    flavor = "forever";
    interface = 16001;
  };

  meta = {
    displayName = "SpellActivationOverlay";
    description = "Spell activation overlays and glowing action buttons for WoW Forever";
    homepage = "https://www.curseforge.com/wow/addons/spellactivationoverlay";
    license = lib.licenses.mit;
  };
}
