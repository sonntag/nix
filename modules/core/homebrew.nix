{lib, ...}: {
  den.default.darwin.homebrew = {
    enable = true;
    onActivation = {
      cleanup = lib.mkDefault "zap";
      extraFlags = ["--force-cleanup"];
    };
  };
}
