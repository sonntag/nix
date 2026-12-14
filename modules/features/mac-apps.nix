{
  den.aspects.mac-apps.darwin.homebrew = {
    casks = [
      "font-libron"
      "obsidian"
      {
        name = "mikker/tap/tuna";
        trusted = true;
      }
      "zed"
    ];

    brews = ["mas"];
    masApps = {
      PCalc = 403504866;
      Yoink = 457622435;
    };
  };
}
