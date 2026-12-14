{
  lib,
  python3,
  nix,
  git,
  makeWrapper,
  stdenvNoCC,
  program ? "nix-addon-updater",
  module ? "updater.main",
}:

stdenvNoCC.mkDerivation {
  pname = program;
  version = "0.1.0";
  src = lib.cleanSourceWith {
    src = ../..;
    filter = path: type: lib.cleanSourceFilter path type && baseNameOf path != "__pycache__";
  };
  nativeBuildInputs = [ makeWrapper ];
  dontBuild = true;
  doCheck = true;
  nativeCheckInputs = [ python3 git ];

  checkPhase = ''
    runHook preCheck

    PYTHONPATH="$PWD" python -m unittest discover -s tests/shared

    export GIT_CONFIG_GLOBAL=/dev/null
    export GIT_CONFIG_NOSYSTEM=1
    PYTHONPATH="$PWD:$PWD/tests/updater" python -m unittest test_toc test_updater test_updater_logging test_releases test_commit_message
    PYTHONPATH="$PWD" python -m unittest discover -s tests/generator

    runHook postCheck
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/lib/nix-addon-manager/updater" "$out/bin"
    cp -r addon_manager "$out/lib/nix-addon-manager/"
    cp -r updater/*.py updater/releases "$out/lib/nix-addon-manager/updater/"
    makeWrapper ${python3}/bin/python3 "$out/bin/${program}" \
      --add-flags "-m ${module}" \
      --prefix PYTHONPATH : "$out/lib/nix-addon-manager" \
      --prefix PATH : ${lib.makeBinPath [ nix ]}

    runHook postInstall
  '';

  meta = {
    description = "Generate and update pinned World of Warcraft addon packages";
    mainProgram = program;
    platforms = lib.platforms.linux;
  };
}
