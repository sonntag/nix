{
  den.aspects.git.homeManager = {lib, ...}: {
    programs.git = with lib; {
      enable = true;
      signing.format = mkDefault null;
      settings.user = {
        name = "Justin Sonntag";
        email = mkDefault "justin.sonntag@gmail.com";
      };
      iniContent = {
        core = {
          untrackedCache = true;
          fsmonitor = true;
        };
        init = {defaultBranch = "main";};
        pull = {rebase = false;};
        push = {autoSetupRemote = true;};
        rebase = {updateRefs = true;};
      };
    };
  };
}
