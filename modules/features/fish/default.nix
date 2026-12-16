{
  den.aspects.fish.homeManager = {pkgs, ...}: {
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

          # Re-source the nix-darwin and home-manager fish config when a switch
          # changes it, so open shells pick up new env vars, aliases, functions
          # and store paths. Each generated file guards against being sourced
          # twice, so those guards have to be cleared first.
          function __nix_fish_config_files
            path resolve /etc/fish/nixos-env-preinit.fish /etc/fish/config.fish ~/.config/fish/config.fish
          end
          set -g __nix_fish_config_state (__nix_fish_config_files)

          function __nix_reload_fish_config --on-event fish_prompt
            set -l current (__nix_fish_config_files)
            test "$current" = "$__nix_fish_config_state"; and return
            set -g __nix_fish_config_state $current

            # nix-darwin system environment. The preinit file only runs at
            # startup (and erases fish_function_path), so source the
            # set-environment script it points at directly. It sets PATH from
            # scratch, so the home-manager vars below are re-applied on top.
            set -l set_env (string match -rg 'fenv source (\S+)' < /etc/fish/nixos-env-preinit.fish)
            if test -n "$set_env"
              set -e __NIX_DARWIN_SET_ENVIRONMENT_DONE
              set -p fish_function_path ${pkgs.fishPlugins.foreign-env}/share/fish/vendor_functions.d
              fenv source $set_env >/dev/null
              set -e fish_function_path[1]
            end

            # nix-darwin /etc/fish/config.fish (programs.fish.*Init, aliases).
            set -e __fish_nix_darwin_general_config_sourced
            set -e __fish_nix_darwin_login_config_sourced
            set -e __fish_nix_darwin_interactive_config_sourced
            source /etc/fish/config.fish

            # home-manager config.fish. The direnv hook is wrapped in
            # `if not functions -q __direnv_export_eval`, so erase the old hook
            # or it keeps calling a direnv that may have been garbage collected.
            functions -e __direnv_export_eval __direnv_export_eval_2 __direnv_cd_hook __direnv_update_fish_complete_path
            set -e __HM_SESS_VARS_SOURCED
            set -e __fish_home_manager_config_sourced
            source ~/.config/fish/config.fish
          end
        '';
    };
  };
}
