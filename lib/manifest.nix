{
  addonCatalog,
  installationFile,
}:
let
  inherit (import (builtins.toPath addonCatalog)) pkgs addons;
  inherit (pkgs) lib;
  installation =
    (lib.evalModules {
      specialArgs = {
        inherit pkgs addons installationFile;
      };
      modules = [ ./installation.nix ];
    }).config.installation;
  manifest = {
    schema = 2;
    gamePath = installation.gamePath;
    packages = map (package: {
      name = package.pname;
      inherit (package) version;
      path = toString package;
      directories = package.addonDirectories;
      compatibility = package.gameCompatibility or null;
      sources = map (source: {
        inherit (source) url;
        hash = source.outputHash;
        hashAlgorithm = source.outputHashAlgo;
      }) (package.srcs or [ ]);
    }) (pkgs.lib.concatMap (package: package.paths or [ package ]) installation.addons);
  };
in
# Named outputs let the CLI apply arguments via --file and --argstr without
# generating an inline Nix expression.
{
  preview = manifest;

  # This JSON file preserves the installation metadata and builds and retains
  # the selected addons through a single GC root.
  build = pkgs.writeText "addon-manifest.json" (builtins.toJSON manifest);
}
