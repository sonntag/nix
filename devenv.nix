{pkgs, ...}: {
  # For editing secrets and enrolling machines. See "Machine identities" in the
  # README.
  packages = [
    pkgs.age
    pkgs.git
    pkgs.sops
  ];

  scripts = {
    format = {
      description = "Format the Nix files";
      exec = ''nix fmt -- "$@"'';
    };
    diagram = {
      description = "Regenerate the files in diagrams/";
      exec = "nix run .#write-diagram";
    };
  };

  # Run with `devenv test`. The same checks as .github/workflows/check.yaml.
  enterTest = ''
    nix fmt -- --check .
    nix build --no-link --print-build-logs ".#checks.${pkgs.stdenv.hostPlatform.system}.consumer"
  '';
}
