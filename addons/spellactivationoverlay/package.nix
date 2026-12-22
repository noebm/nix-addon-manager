{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spellactivationoverlay";
  version = "3.2.5";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10509/39/SpellActivationOverlay-3.2.5-forever.zip";
      hash = "sha256-+6gQzkAiZvscQ8DA7azrE0mztLc9H8f5TZ//EH0IQKA=";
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
