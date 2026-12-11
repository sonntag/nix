{
  den.aspects.justin.homeManager = {pkgs, ...}: {
    programs.fish = {
      # An abbreviation, not an alias: it expands only when typed at the prompt,
      # so hooks and scripts running inside the shell (e.g. devenv's) still get
      # the real `cat`. It also resolves bat through PATH rather than a store
      # path baked in when the shell started.
      shellAbbrs.cat = "bat";

      functions = {
        clear-dns-cache.body = ''
          sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder $argv
        '';

        cx.body = ''
          cd $argv && eza -l
        '';

        cxa.body = ''
          cd $argv && eza -la
        '';

        starship_transient_prompt_func.body = ''
          starship module character
        '';

        # starship_transient_rprompt_func.body = ''
        #   starship module time
        # '';

        tmux-attach-or-create.body =
          /*
          fish
          */
          ''
            set most_recent (tmux list-sessions -f "#{?session_attached,,#{!=:#{session_name},kanata}}" -F "#{session_name},#{session_last_attached}" | \
                string split '\n' | \
                sort -r -t ',' -k2 | \
                head -n 1 | \
                string split ',' | \
                head -n 1)

            if test -n "$most_recent"
                tmux attach-session -t $most_recent
            else
                tmux new-session
            end
          '';
      };

      shellAliases = with pkgs; {
        du = "${dust}/bin/dust";
        g = "${git}/bin/git";
        l = "ll --all";
        ll = "ls -l --icons";
        ld = "ll | grep ^d";
        ls = "${eza}/bin/eza";
        hh = "ll";
        hu = "ls";
        huh = "l";
        hud = "ld";
        ps = "${procs}/bin/procs";
      };

      interactiveShellInit =
        /*
        fish
        */
        ''
          # Start/attach to a tmux session if not already attached.
          # Only auto-tmux when running in Ghostty to keep other terminals (e.g. Codex Desktop) tmux-free.
          # if not set -q TMUX
          #   set -l term_program (string lower -- "$TERM_PROGRAM")
          #   if test "$term_program" = "ghostty"
          #     tmux-attach-or-create
          #   end
          # end

          # Enable vi keybindings
          fish_vi_key_bindings

          # Disable welcome message
          set fish_greeting

          # Re-source config.fish when a home-manager switch changes it, so
          # open shells pick up new aliases, functions and store paths.
          set -g __hm_fish_config (path resolve ~/.config/fish/config.fish)
          function __hm_reload_fish_config --on-event fish_prompt
            set -l current (path resolve ~/.config/fish/config.fish)
            if test "$current" != "$__hm_fish_config"
              set -g __hm_fish_config $current
              # config.fish only runs once per shell unless this guard is cleared.
              set -e __fish_home_manager_config_sourced
              source ~/.config/fish/config.fish
            end
          end
        '';
    };
  };
}
