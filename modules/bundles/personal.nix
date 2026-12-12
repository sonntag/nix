{den, ...}: {
  # Everything that should only be on my personal Macs.
  den.aspects.personal = {
    includes = with den.aspects; [
      github-ssh
      homebrew
      mac-apps
      nix-homebrew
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
        "dropbox"
        "little-snitch"
        "logseq"
        "obsidian"
        "readdle-spark"
        "thebrowsercompany-dia"
        "whatsapp"
        "zen"
        "zoom"

        # Private browsing and networking
        "aloha-browser"
        "nordvpn"
        "tailscale-app"
        "tor-browser"

        # 3D printing
        "bambu-studio"

        # Music and recording
        "ableton-live-suite"
        "blackhole-2ch"
        "rekordbox"
      ];

      masApps = {
        DaisyDisk = 411643860;
        Screens = 1663047912;
      };
    };
  };
}
