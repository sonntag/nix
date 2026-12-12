{den, sonntagInputs, ...}: {
  den.aspects.spotify = {
    includes = [(den.batteries.unfree ["spotify"])];

    homeManager = {
      pkgs,
      ...
    }: let
      spicePkgs = sonntagInputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
    in {
      imports = [
        sonntagInputs.spicetify-nix.homeManagerModules.default
      ];

      home.packages = with pkgs; [
        spotify
      ];

      programs.spicetify = {
        enable = true;
        enabledExtensions = with spicePkgs.extensions; [
          adblock
          hidePodcasts
          shuffle # shuffle+ (special characters are sanitized out of extension names)
        ];
        theme = spicePkgs.themes.ziro;
        colorScheme = "rose-pine";
      };
    };
  };
}
