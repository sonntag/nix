{
  den.aspects.wrath.darwin = {config, ...}: let
    inherit (config.users.users.${config.system.primaryUser}) home;
    stack = path: {
      folder = {
        inherit path;
        displayas = "stack";
        showas = "fan";
        arrangement = "date-added";
      };
    };
  in {
    system.defaults.dock = {
      persistent-apps = [
        "/System/Applications/Messages.app"
        "/Applications/Yab.app"
        "/Applications/Discord.app"
        "/Applications/Spark Desktop.app"
        "/Applications/Things3.app"
        "/Applications/Obsidian.app"
        "/System/Applications/Calendar.app"
        "/Applications/Ghostty.app"
        "/Applications/Rex.app"
        "/Applications/ChatGPT.app"
      ];
      persistent-others = [
        (stack "${home}/Desktop")
        (stack "${home}/Downloads")
      ];
    };
  };
}
