{
  den.aspects.nix-homebrew.darwin = {
    config,
    inputs,
    lib,
    ...
  }: {
    imports = [inputs.nix-homebrew.darwinModules.nix-homebrew];

    nix-homebrew = {
      enable = true;
      user = lib.mkDefault config.system.primaryUser;
      autoMigrate = true;
      enableRosetta = false;
    };
  };
}
