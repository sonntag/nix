{
  inputs,
  lib,
  ...
}: let
  # Class modules use `inputs` in `imports`, which is resolved before module
  # arguments exist, so it has to be a real specialArg.
  withInputs = build: args:
    build (args
      // {
        specialArgs = (args.specialArgs or {}) // {inherit inputs;};
      });

  builders = {
    darwin = inputs.darwin.lib.darwinSystem;
    nixos = inputs.nixpkgs.lib.nixosSystem;
  };
in {
  den.schema.host = {config, ...}:
    lib.mkIf (builders ? ${config.class}) {
      instantiate = lib.mkDefault (withInputs builders.${config.class});
    };
}
