{
  perSystem = {pkgs, ...}: {
    # `nix fmt` passes no paths by default, and alejandra needs one.
    # It also ignores .gitignore, so skip devenv's generated files explicitly.
    formatter = pkgs.writeShellApplication {
      name = "fmt";
      runtimeInputs = [pkgs.alejandra];
      text = ''alejandra --quiet --exclude ./.devenv "''${@:-.}"'';
    };
  };
}
