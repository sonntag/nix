{den, ...}: {
  # These are the aspects that should only be on my personal hosts
  den.aspects.personal = {
    includes = with den.aspects; [
      anonymous
      dropbox
      ent
      homebrew
      mac-apps
      nix-homebrew
      printing-3d
      recording
    ];

    darwin.homebrew = {
      # Homebrew is fully declared on personal hosts: remove anything that isn't.
      onActivation = {
        cleanup = "zap";
        extraFlags = [
          "--force-cleanup"
        ];
      };

      casks = [
        "chatgpt"
        "little-snitch"
        "logseq"
        "obsidian"
        "readdle-spark"
        "thebrowsercompany-dia"
        "whatsapp"
        "zen"
        "zoom"
      ];

      masApps = {
        DaisyDisk = 411643860;
        Screens = 1663047912;
      };
    };
  };
}
