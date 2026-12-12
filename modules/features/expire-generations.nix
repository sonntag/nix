{
  # Determinate Nixd collects garbage when disk space runs low, but it leaves old
  # system generations alone, and each one keeps everything it uses alive. Remove
  # those weekly and leave the store itself to Determinate.
  den.aspects.expire-generations.darwin = {
    config,
    lib,
    ...
  }: {
    launchd.daemons.expire-generations = {
      command = lib.escapeShellArgs [
        (lib.getExe' config.nix.package "nix")
        "profile"
        "wipe-history"
        "--profile"
        "/nix/var/nix/profiles/system"
        "--older-than"
        "30d"
      ];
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
