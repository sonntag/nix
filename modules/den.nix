{
  den,
  inputs,
  lib,
  ...
}: {
  imports = [
    inputs.den.flakeModule
    inputs.den.flakeOutputs.homeConfigurations
    # Standalone aspect library, for flakes that want single aspects without this
    # flake's defaults. Flakes that extend this one import flakeModules.default.
    (inputs.den.namespace "sonntag" true)
  ];

  # Host aspects are projected into every class listed here. Including
  # `nixible` lets host policies participate when resolving a user's playbooks.
  den.schema.user.classes = lib.mkDefault ["homeManager" "nixible"];

  # justin's own `darwin` content (user definition, system defaults) belongs on
  # the host. Opt in explicitly rather than relying on den's transition default,
  # which ends 2027-01-01. See https://github.com/denful/den/issues/694.
  den.schema.host.includes = [den.batteries.user-aspects];
}
