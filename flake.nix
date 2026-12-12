{
  description = "Justin's nix config";

  outputs = inputs: let
    # This repo's own machines and repo tooling. Everything else under ./modules
    # is shared with flakes that extend this one.
    isLocal = path: builtins.match ".*/(hosts|flake)/.*" (toString path) != null;

    shared = {
      imports = [(inputs.import-tree.filterNot isLocal ./modules)];
      # `inputs` is always the inputs of the flake being evaluated. Shared modules
      # use `sonntagInputs` to reach the dependencies pinned here instead.
      _module.args.sonntagInputs = inputs;
    };
  in
    inputs.flake-parts.lib.mkFlake {inherit inputs;} {
      imports = [
        shared
        (inputs.import-tree.filter isLocal ./modules)
      ];
      flake.flakeModules.default = shared;
    };

  inputs = {
    # ==== Core ====

    # Main package repository
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    determinate = {
      url = "https://flakehub.com/f/DeterminateSystems/determinate/3";
      # inputs.nixpkgs.follows = "nixpkgs";
      # inputs.nix.inputs.nixpkgs.follows = "nixpkgs";
    };

    import-tree.url = "github:vic/import-tree";
    flake-aspects.url = "github:vic/flake-aspects";
    den.url = "github:vic/den";
    den-diagram.url = "github:denful/den-diagram";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    # NixOS-esque configuration for Darwin (MacOS)
    darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # NixOS-esque configuration of home directories
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # ==== Deploy ====

    # Secrets decrypted at runtime, for NixOS/nix-darwin and home-manager
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    comin = {
      url = "github:nlewo/comin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # ==== Programs ====

    # `nix-darwin` module to manage a homebrew installation
    # (`nix-darwin` can manage packages/casks from homebrew OOTB,
    #  but doesn't have support for installing homebrew itself)
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    # NOTE: deliberately do *not* set `inputs.nixpkgs.follows = "nixpkgs"`.
    # helix.cachix.org is built against the nixpkgs pinned inside this flake;
    # overriding it changes every grammar's stdenv hash and busts the cache,
    # forcing all treesitter grammars to build from source.
    # The Steel plugin system lives on the `steel-event-system` branch; the
    # default branch (master) is just an upstream Helix mirror without plugins.
    helix.url = "github:mattwparas/helix/steel-event-system";

    # Provides tools for customizing the look and feel of Spotify
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvim = {
      url = "github:sonntag/nvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Not a flake: plain Nix built with our nixpkgs.
    ent = {
      url = "git+ssh://git@github.com/sonntag/git-ent-cli";
      flake = false;
    };

    # Run Ansible playbooks defined in Nix, for imperative configuration
    # that doesn't fit the declarative nix-darwin/home-manager model.
    nixible.url = "gitlab:TECHNOFAB/nixible?dir=lib";
  };
}
