{
  lib,
  python3,
  nix,
  makeWrapper,
  stdenvNoCC,
}:

stdenvNoCC.mkDerivation {
  pname = "nix-addon-manager";
  version = "0.6.0";
  src = lib.fileset.toSource {
    root = ../..;
    fileset = lib.fileset.unions [
      (lib.fileset.fileFilter (file: file.hasExt "py") ../../addon_manager)
      (lib.fileset.fileFilter (file: file.hasExt "py") ../../tests/shared)
      (lib.fileset.fileFilter (file: file.hasExt "py") ../../installer)
      (lib.fileset.fileFilter (file: file.hasExt "py") ../../tests/installer)
      ../../lib/manifest.nix
      ../../lib/installation.nix
      ../../lib/types.nix
    ];
  };
  nativeBuildInputs = [ makeWrapper ];
  dontBuild = true;
  doCheck = true;
  nativeCheckInputs = [ python3 ];

  checkPhase = ''
    runHook preCheck

    PYTHONPATH="$PWD" python -m unittest discover -s tests/shared

    # Manifest evaluation needs Nix store access outside the build sandbox.
    PYTHONPATH="$PWD:$PWD/tests/installer" python -m unittest test_installer test_installations test_generations

    runHook postCheck
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/lib/nix-addon-manager" "$out/bin"
    cp -r addon_manager installer lib "$out/lib/nix-addon-manager/"
    makeWrapper ${python3}/bin/python3 "$out/bin/nix-addon-manager" \
      --add-flags "-m installer.main" \
      --prefix PYTHONPATH : "$out/lib/nix-addon-manager" \
      --prefix PATH : ${lib.makeBinPath [ nix ]}

    runHook postInstall
  '';

  meta = {
    description = "Install declaratively selected World of Warcraft addons";
    mainProgram = "nix-addon-manager";
    platforms = lib.platforms.linux;
  };
}
