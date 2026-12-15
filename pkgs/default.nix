{ pkgs }:
let
  installer = pkgs.callPackage ./installer/package.nix { };
  addonCatalog = pkgs.callPackage ./addon-catalog/package.nix { };
in
{
  addon-catalog = addonCatalog;
  updater = pkgs.callPackage ./updater/package.nix { };
  generate-addon = pkgs.callPackage ./updater/package.nix {
    program = "nix-addon-generate";
    module = "addon_manager.updater.generate";
  };
  installer = pkgs.runCommand installer.name {
    nativeBuildInputs = [ pkgs.makeWrapper ];
    inherit (installer) meta;
  } ''
    mkdir -p "$out/bin"
    makeWrapper ${installer}/bin/nix-addon-manager "$out/bin/nix-addon-manager" \
      --add-flags "--addon-catalog ${addonCatalog}"
  '';
}
