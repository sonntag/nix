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
        "1password"
        "1password-cli"
        "chatgpt"
        "claude"
        "discord"
        "dropbox"
        "gifox"
        "helium-browser"
        "little-snitch"
        "logseq"
        "readdle-spark"
        "thebrowsercompany-dia"
        "whatsapp"
        "xnapper"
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
        Safari1Password = 1569813296;
        Screens = 1663047912;
        Things = 904280696;

        Keynote = 361285480;
        Numbers = 361304891;
        Pages = 361309726;

        # Apple Creator Studio
        Compressor = 6746516157;
        FinalCutPro = 1631624924;
        LogicPro = 1615087040;
        MainStage = 6746637089;
        Motion = 6746637149;
        PixelmatorPro = 6746662575;
      };
    };
  };
}
