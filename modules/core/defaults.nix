{den, ...}: let
  pkgsOverlay = import ../../overlays;
in {
  den.default.darwin = {
    config,
    inputs,
    lib,
    ...
  }: {
    includes = [
      den.batteries.hostname
    ];

    imports = [
      inputs.determinate.darwinModules.default
      inputs.comin.darwinModules.comin
      inputs.sops-nix.darwinModules.sops
    ];

    system.stateVersion = 6;
    nixpkgs.hostPlatform = "aarch64-darwin";
    nixpkgs.overlays = [pkgsOverlay];

    # macOS keeps `ComputerName` (the friendly name shown in Finder, AirDrop, and
    # Sharing) separate from `HostName`/`LocalHostName`. Only the latter two follow
    # `networking.hostName`, so without this a renamed host keeps whatever display
    # name macOS was originally set up with.
    networking.computerName = lib.mkDefault config.networking.hostName;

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

  den.default.nixos = {inputs, ...}: {
    nixpkgs.overlays = [pkgsOverlay];
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";
      extraSpecialArgs = {inherit inputs;};
    };
  };
}
