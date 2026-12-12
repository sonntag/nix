{
  perSystem = {pkgs, ...}: {
    # `nix fmt` passes no paths by default, and alejandra needs one.
    formatter = pkgs.writeShellApplication {
      name = "fmt";
      runtimeInputs = [pkgs.alejandra];
      text = ''alejandra --quiet "''${@:-.}"'';
    };
  };
}
