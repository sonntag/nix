{inputs, ...}: let
  mkHome = system: {
    pkgs = import inputs.nixpkgs {
      inherit system;
      overlays = [(import ../../overlays)];
    };
    instantiate = {
      pkgs,
      modules,
    }:
      inputs.home-manager.lib.homeManagerConfiguration {
        inherit pkgs modules;
        extraSpecialArgs = {inherit inputs;};
      };
  };
in {
  den.homes.aarch64-darwin.justin = mkHome "aarch64-darwin";
  den.homes.x86_64-linux.justin = mkHome "x86_64-linux";
  den.homes.aarch64-linux.justin = mkHome "aarch64-linux";
}
