{
  # The flake is in git with a lock file, so any old system can be rebuilt. Keep
  # only a short history: remove generations older than a week and collect the
  # store garbage they leave behind. Determinate Nixd still collects garbage on
  # its own when disk space runs low.
  den.aspects.expire-generations.darwin = {
    config,
    lib,
    pkgs,
    ...
  }: let
    nix = lib.getExe' config.nix.package "nix";
    nh = config.programs.nh;
  in {
    launchd.daemons.expire-generations = {
      command =
        if nh.enable
        then
          # `nh clean all` also expires Home Manager profiles and stale gcroots
          # (including direnv's), keeping at least 3 generations of each profile.
          lib.escapeShellArgs [
            (lib.getExe nh.package)
            "clean"
            "all"
            "--keep-since"
            "7d"
            "--keep"
            "3"
          ]
        else
          # `nix profile wipe-history` can't keep a minimum number of generations.
          toString (pkgs.writeShellScript "expire-generations" ''
            set -eu
            ${nix} profile wipe-history --profile /nix/var/nix/profiles/system --older-than 7d
            ${nix} store gc
          '');
      # nh calls nix itself.
      path = lib.optional nh.enable config.nix.package;
      serviceConfig = {
        ProcessType = "Background";
        RunAtLoad = false;
        # Sunday at 12:15. launchd runs it on wake if the Mac was asleep.
        StartCalendarInterval = [
          {
            Weekday = 0;
            Hour = 12;
            Minute = 15;
          }
        ];
        StandardOutPath = "/var/log/expire-generations.log";
        StandardErrorPath = "/var/log/expire-generations.log";
      };
    };
  };
}
