# Evaluates a Mac in a flake that extends this one, the way the README
# describes, so a feature that leaks into every host fails here first.
{
  inputs,
  lib,
  self,
  ...
}: let
  consumer = inputs.flake-parts.lib.mkFlake {inputs = inputs // {sonntag-nix = self;};} ({den, ...}: {
    imports = [self.flakeModules.default];
    systems = ["aarch64-darwin"];
    den.hosts.aarch64-darwin = {
      bare.users.justin = {};
      work.users.justin = {};
    };
    den.aspects.bare.includes = [den.batteries.hostname];
    den.aspects.work.includes = [den.batteries.hostname den.aspects.mac-desktop];
  });

  evaluate = name: let
    inherit (consumer.darwinConfigurations.${name}) config;
    casks = map (cask: cask.name) config.homebrew.casks;
  in {
    inherit casks;
    inherit (config.homebrew.onActivation) cleanup;
    masApps = builtins.attrNames config.homebrew.masApps;
    # Forces the whole system to evaluate without making it a build dependency.
    evaluates = builtins.unsafeDiscardStringContext config.system.build.toplevel.drvPath != "";
  };

  expected = {
    bare = {
      casks = [];
      cleanup = "none";
      masApps = [];
      evaluates = true;
    };
    work = {
      casks = ["ghostty"];
      cleanup = "none";
      masApps = [];
      evaluates = true;
    };
  };
  actual = lib.mapAttrs (name: _: evaluate name) expected;
in {
  perSystem = {pkgs, ...}: {
    checks.consumer =
      if actual == expected
      then pkgs.runCommand "consumer-check" {} "touch $out"
      else throw "an extending flake's hosts got ${builtins.toJSON actual}, expected ${builtins.toJSON expected}";
  };
}
