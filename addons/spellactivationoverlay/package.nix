{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spellactivationoverlay";
  version = "3.2.3";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10426/593/SpellActivationOverlay-3.2.3-forever.zip";
      hash = "sha256-BKbMV8vHXj4jcb7Gg3cw7YRW6Qq8f3V8ZxRyWfHJXdo=";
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
