{...}: {
  den.aspects.nixctl.homeManager = {pkgs, ...}: {
    home.packages = [pkgs.nixctl];
  };
}
