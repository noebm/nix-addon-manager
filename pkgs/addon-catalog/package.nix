{
  lib,
  pkgs,
  writeText,
}:
let
  source = lib.fileset.toSource {
    root = ../..;
    fileset = lib.fileset.unions [
      ../../addons
      ../../lib/mk-addon.nix
      ../../lib/mk-addon-bundle.nix
    ];
  };
in
writeText "addon-catalog.nix" ''
  let
    pkgs = import ${pkgs.path} {
      system = ${builtins.toJSON pkgs.stdenv.hostPlatform.system};
      config.allowUnfree = true;
    };
  in
  {
    inherit pkgs;
    addons = import ${source}/addons { inherit pkgs; };
  }
''
