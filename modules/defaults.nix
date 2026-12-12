{
  inputs,
  lib,
  sonntagInputs,
  ...
}: let
  pkgsOverlay = final: _:
    builtins.listToAttrs
    (map (name: {
        name = lib.removeSuffix ".nix" name;
        value = final.callPackage (../pkgs + "/${name}") {};
      })
      (builtins.attrNames (lib.filterAttrs
        (name: type: type == "regular" && lib.hasSuffix ".nix" name)
        (builtins.readDir ../pkgs))));
in {
  den.default.darwin = {
    imports = [
      sonntagInputs.determinate.darwinModules.default
      sonntagInputs.comin.darwinModules.comin
      sonntagInputs.sops-nix.darwinModules.sops
    ];

    system.stateVersion = 6;
    nixpkgs.hostPlatform = "aarch64-darwin";
    nixpkgs.overlays = [pkgsOverlay];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";
      extraSpecialArgs = {
        inherit inputs;
      };
    };
  };

  den.default.homeManager = {pkgs, ...}: {
    home.stateVersion = "24.05";
    fonts.fontconfig.enable = true;

    # On Darwin, home-manager runs as a nix-darwin module (driven by
    # darwin-rebuild), so the standalone CLI isn't needed. On Linux it's a
    # standalone install, so let home-manager manage its own CLI declaratively.
    programs.home-manager.enable = !pkgs.stdenv.hostPlatform.isDarwin;
  };

  den.default.nixos = {
    nixpkgs.overlays = [pkgsOverlay];
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";
      extraSpecialArgs = {inherit inputs;};
    };
  };
}
