{
  den.aspects.mac-apps.darwin.homebrew = {
    casks = [
      "1password"
      "1password-cli"
      "arc"
      "claude"
      "discord"
      "font-libron"
      "gifox"
      "helium-browser"
      {
        name = "mikker/tap/tuna";
        trusted = true;
      }
      "xnapper"
      "zed"
    ];

    brews = ["mas"];
    masApps = {
      PCalc = 403504866;
      Things = 904280696;
      Yoink = 457622435;

      Safari1Password = 1569813296;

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
}
