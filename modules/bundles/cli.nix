{den, ...}: {
  # The terminal environment for every machine I log in to, including the
  # standalone Home Manager targets.
  den.aspects.cli.includes = with den.aspects; [
    # Shell
    atuin
    direnv
    fish
    fzf
    ghostty
    starship
    tmux

    # Editors
    nvim

    # Version control
    difftastic
    ent
    git
    lazygit

    # Tools
    bat
    devenv
    man
    nixctl
    utils
  ];
}
