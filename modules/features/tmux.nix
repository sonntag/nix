{
  den.aspects.tmux.homeManager = {pkgs, ...}: {
    programs.tmux = rec {
      enable = true;

      baseIndex = 1;
      prefix = "C-b";
      keyMode = "vi";
      mouse = true;
      terminal = "$TERM";
      shell = "$SHELL";
      resizeAmount = 5;

      # Copied from sensible
      escapeTime = 0;
      historyLimit = 50000;
      aggressiveResize = true;

      extraConfig = ''
        # Options
        #set -as terminal-features "$TERM:RGB" # 24-bit color

        set -g renumber-windows on # Renumber windows when a window is closed
        set -g detach-on-destroy off # Don't exit from tmux when closing a session
        #set -g set-clipboard on # Use system clipboard

        # For Pi coding agent
        set -g extended-keys on # allow sending complex modifier key combinations
        set -g extended-keys-format csi-u

        # Copied from sensible
        set -g display-time 4000
        set -g status-interval 5
        set -g status-keys emacs
        set -g focus-events on
        bind b last-window
        bind C-p previous-window
        bind C-n next-window

        # Allows image.nvim to work
        set -gq allow-passthrough on
        #set -g visual-activity off

        # Appearance
        set -g status-position top
        set -g status-justify absolute-centre

        # Copy Mode
        #bind-key -T copy-mode-vi v send-keys -X begin-selection
        #bind-key -T copy-mode-vi C-v send-keys -X rectangle-toggle

        # Reload Tmux config
        bind R source-file ~/.config/tmux/tmux.conf \; display "Tmux config reloaded!"

        # Split windows
        #unbind %
        #bind | split-window -h -c "#{pane_current_path}"
        #unbind '"'
        #bind - split-window -v -c "#{pane_current_path}"

        # Resize windows
        #unbind Right
        #bind -r Right resize-pane -R ${toString resizeAmount}
        #unbind Left
        #bind -r Left resize-pane -L ${toString resizeAmount}
        #unbind Up
        #bind -r Up resize-pane -U ${toString resizeAmount}
        #unbind Down
        #bind -r Down resize-pane -D ${toString resizeAmount}
        #unbind z
        #bind -r Space resize-pane -Z

        # nvim-tmux-navigator

        # Smart pane switching with awareness of Vim splits.
        # See: https://github.com/christoomey/vim-tmux-navigator

        # decide whether we're in a Vim process
        is_vim="ps -o state= -o comm= -t '#{pane_tty}' \
            | grep -iqE '^[^TXZ ]+ +(\\S+\\/)?g?(view|n?vim?x?)(diff)?$'"

        bind-key -n 'C-h' if-shell "$is_vim" 'send-keys C-h' 'select-pane -L'
        bind-key -n 'C-j' if-shell "$is_vim" 'send-keys C-j' 'select-pane -D'
        bind-key -n 'C-k' if-shell "$is_vim" 'send-keys C-k' 'select-pane -U'
        bind-key -n 'C-l' if-shell "$is_vim" 'send-keys C-l' 'select-pane -R'

        tmux_version='$(tmux -V | sed -En "s/^tmux ([0-9]+(.[0-9]+)?).*/\1/p")'

        if-shell -b '[ "$(echo "$tmux_version < 3.0" | bc)" = 1 ]' \
            "bind-key -n 'C-\\' if-shell \"$is_vim\" 'send-keys C-\\'  'select-pane -l'"
        if-shell -b '[ "$(echo "$tmux_version >= 3.0" | bc)" = 1 ]' \
            "bind-key -n 'C-\\' if-shell \"$is_vim\" 'send-keys C-\\\\'  'select-pane -l'"

        bind-key -n 'C-Space' if-shell "$is_vim" 'send-keys C-Space' 'select-pane -t:.+'

        # Debug: show the processes on the current pane's tty and the is_vim result
        bind-key V run-shell "ps -o state= -o comm= -t '#{pane_tty}'; if $is_vim; then echo 'is_vim: true'; else echo 'is_vim: false'; fi"

        bind-key -T copy-mode-vi 'C-h' select-pane -L
        bind-key -T copy-mode-vi 'C-j' select-pane -D
        bind-key -T copy-mode-vi 'C-k' select-pane -U
        bind-key -T copy-mode-vi 'C-l' select-pane -R
        bind-key -T copy-mode-vi 'C-\' select-pane -l
        bind-key -T copy-mode-vi 'C-Space' select-pane -t:.+
      '';

      plugins = with pkgs; [
        {
          plugin = tmuxPlugins.better-mouse-mode;
          extraConfig = ''
            set -g @scroll-without-changing-pane 'on'
            set -g @scroll-in-moused-over-pane 'on'
            set -g @emulate-scroll-for-no-mouse-alternate-buffer 'on'
          '';
        }
        {
          plugin = tmuxPlugins.continuum;
          extraConfig = "set -g @continuum-restore 'on'";
        }
        {
          plugin = tmuxPlugins.rose-pine;
          extraConfig = ''
            set -g @rose_pine_variant 'main'
            set -g @rose_pine_host 'on'
            set -g @rose_pine_hostname_short 'on'
            set -g @rose_pine_directory 'on'

            set -g @rose_pine_disable_active_window_menu 'off'
          '';
        }
        # {
        #   plugin = inputs.tmux-sessionx.packages.${pkgs.stdenv.hostPlatform.system}.default;
        #   extraConfig = ''
        #     unbind o
        #     set -g @sessionx-bind 'o'
        #     set -g @sessionx-window-height '85%'
        #     set -g @sessionx-window-width '75%'
        #     set -g @sessionx-zoxide-mode 'on'
        #   '';
        # }
        tmuxPlugins.resurrect
        # tmuxPlugins.vim-tmux-navigator
      ];
    };
  };
}
