{sonntagInputs, ...}: {
  den.aspects.nix-homebrew.darwin = {
    imports = [sonntagInputs.nix-homebrew.darwinModules.nix-homebrew];

    nix-homebrew = {
      enable = true;
      autoMigrate = true;
      enableRosetta = false;
    };
  };
}
