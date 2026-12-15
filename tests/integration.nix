{
  pkgs,
  nixpkgs,
  git-hooks,
}:

pkgs.testers.runNixOSTest {
  name = "addon-integration";

  # Allow software emulation on builders without KVM.
  requiredFeatures.kvm = false;

  nodes.machine = {
    virtualisation = {
      memorySize = 2048;
      writableStore = true;
      additionalPaths = [
        (pkgs.lib.cleanSource ../.)
        nixpkgs.outPath
        git-hooks.outPath
        git-hooks.inputs.flake-compat.outPath
        pkgs.stdenvNoCC
        pkgs.unzip
      ];
    };
    environment.systemPackages = [ pkgs.python3 ];
    nix.settings = {
      experimental-features = [ "nix-command" "flakes" ];
      substituters = [ ];
    };
  };

  testScript = ''
    from datetime import timedelta

    machine.start()
    machine.wait_for_unit("multi-user.target")
    machine.succeed("cp -r ${pkgs.lib.cleanSource ../.} /tmp/repository && chmod -R u+w /tmp/repository")

    # Resolve flake inputs from preloaded paths, without network access.
    machine.succeed(
        "cd /tmp/repository && nix flake lock --offline "
        "--override-input nixpkgs path:${nixpkgs.outPath} "
        "--override-input git-hooks path:${git-hooks.outPath} "
        "--override-input git-hooks/flake-compat path:${git-hooks.inputs.flake-compat.outPath}"
    )
    machine.succeed(
        "cd /tmp/repository && PYTHONPATH=.:tests/integration python -m unittest -v test_manifest test_addon_build",
        timeout=timedelta(minutes=10),
    )
  '';
}
