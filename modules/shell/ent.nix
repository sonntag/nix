{
  den.aspects.justin.homeManager = {
    config,
    inputs,
    ...
  }: {
    imports = ["${inputs.ent}/nix/hm-module.nix"];
    programs.ent = {
      enable = true;
      settings = {owner = "sonntag";};
      repos = [
        {
          name = "sonntag/nix";
          path = "${config.home.homeDirectory}/.local/share/sonntag-nix";
        }
      ];
    };
  };
}
