{
  # Scheduled cleaning (`programs.nh.clean`) needs `nix.enable`, which is off
  # because Determinate manages Nix. expire-generations uses nh instead when
  # this aspect is included.
  den.aspects.nh.darwin = {
    config,
    lib,
    ...
  }: {
    programs.nh = {
      enable = true;
      flake = lib.mkDefault "${config.users.users.${config.system.primaryUser}.home}/.local/share/sonntag-nix";
    };
  };
}
