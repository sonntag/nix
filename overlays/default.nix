# Every `pkgs/<name>.nix` as `pkgs.<name>`.
final: prev: let
  inherit (prev) lib;
  isPackage = name: type: type == "regular" && lib.hasSuffix ".nix" name;
in
  lib.mapAttrs' (file: _: {
    name = lib.removeSuffix ".nix" file;
    value = final.callPackage (../pkgs + "/${file}") {};
  })
  (lib.filterAttrs isPackage (builtins.readDir ../pkgs))
