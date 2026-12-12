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
    zellij

    # Editors
    helix
    nvim

    # Version control
    difftastic
    ent
    git
    jj
    lazygit

    # Tools
    bat
    devenv
    man
    nixctl
    utils

    # Agents
    claude-code
    mcp
    pi-coding-agent
    playwright-mcp
  ];
}
