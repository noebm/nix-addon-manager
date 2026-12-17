{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spellactivationoverlay";
  version = "3.2.2";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10368/376/SpellActivationOverlay-3.2.2-forever.zip";
      hash = "sha256-riQJnCdtsfAzvxUCPdraT1UtNy3ZYwx7+MAurK1THhE=";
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
