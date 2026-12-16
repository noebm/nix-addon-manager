{
  lib,
  mkAddon,
  fetchurl,
}:

mkAddon {
  pname = "spellactivationoverlay";
  version = "3.2.1";

  srcs = [
    (fetchurl {
      url = "https://edge.forgecdn.net/files/10342/856/SpellActivationOverlay-3.2.1-forever.zip";
      hash = "sha256-a5oghvECtmZ/Mcw44IfyruG39przZJptBJ5MCezsAUc=";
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
