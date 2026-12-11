{
  den.aspects.justin.homeManager = {pkgs, ...}: {
    programs.bat = {
      enable = true;
      config.theme = "rose-pine";
      themes = {
        rose-pine = {
          src = pkgs.fetchFromGitHub {
            owner = "rose-pine";
            repo = "tm-theme"; # Bat uses sublime syntax for its themes
            rev = "6d556734541ccb04172e81fd58de4a35fff72d19";
            sha256 = "sha256-5+fG21KbB7bdPvszkz9Ftl6fCDGs17fJNTAXFRFWZGo=";
          };
          file = "dist/rose-pine.tmTheme";
        };
      };
    };
  };
}
