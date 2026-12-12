{sonntagInputs, ...}: {
  den.aspects.justin.homeManager = {
    pkgs,
    ...
  }: {
    home.packages = [
      sonntagInputs.nvim.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
    home.sessionVariables.EDITOR = "nvim";
  };
}
