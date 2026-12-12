# Nix configuration: wrath

Generated from Den's resolved aspect graph for the `darwin`,
`homeManager`, and `user` classes. The SVG is rendered with Graphviz;
the equivalent Mermaid source is included below.

![Resolved Nix configuration](./nix-config.svg)

```mermaid
%%{init: {"elk":{"mergeEdges":true,"nodePlacementStrategy":"BRANDES_KOEPF"},"flowchart":{"wrappingWidth":500},"layout":"elk","theme":"base","themeVariables":{"activationBkgColor":"#1f1d2e","activationBorderColor":"#6e6a86","actorBkg":"#1f1d2e","actorBorder":"#908caa","actorLineColor":"#908caa","actorTextColor":"#e0def4","background":"#191724","classText":"#e0def4","clusterBkg":"#1f1d2e","clusterBorder":"#6e6a86","edgeLabelBackground":"#191724","labelBoxBkgColor":"#1f1d2e","labelBoxBorderColor":"#908caa","labelTextColor":"#e0def4","lineColor":"#908caa","loopTextColor":"#e0def4","mainBkg":"#1f1d2e","nodeBkg":"#1f1d2e","nodeBorder":"#908caa","nodeTextColor":"#e0def4","noteBkgColor":"#1f1d2e","noteBorderColor":"#6e6a86","noteTextColor":"#e0def4","pie1":"#eb6f92","pie2":"#f6c177","pie3":"#ebbcba","pie4":"#31748f","pie5":"#9ccfd8","pie6":"#c4a7e7","pie7":"#f6c177","pie8":"#908caa","pieLegendTextColor":"#e0def4","pieOuterStrokeColor":"#6e6a86","pieSectionTextColor":"#e0def4","pieStrokeColor":"#6e6a86","pieTitleTextColor":"#e0def4","primaryBorderColor":"#908caa","primaryColor":"#1f1d2e","primaryTextColor":"#e0def4","secondBkg":"#1f1d2e","secondaryBorderColor":"#6e6a86","secondaryColor":"#1f1d2e","secondaryTextColor":"#e0def4","sequenceNumberColor":"#191724","signalColor":"#908caa","signalTextColor":"#e0def4","tertiaryBorderColor":"#6e6a86","tertiaryColor":"#1f1d2e","tertiaryTextColor":"#e0def4","textColor":"#e0def4","titleColor":"#e0def4"}}}%%
graph LR
  wrath([wrath]):::root

  subgraph ctx_user_justin["user: justin"]
  user___policy_hm_user_detect_[/"user/<policy:hm-user-detect>"\]:::user___policy_hm_user_detect__c
  atuin["atuin"]:::atuin_c
  bat["bat"]:::bat_c
  claude_code["claude-code"]:::claude_code_c
  cli["cli"]:::cli_c
  den__batteries__define_user[/"batteries/define-user"\]:::den__batteries__define_user_c
  define_user_account["define-user-account"]:::define_user_account_c
  define_user__justin_wrath{{"define-user/justin@wrath"}}:::define_user__justin_wrath_c
  devenv["devenv"]:::devenv_c
  difftastic["difftastic"]:::difftastic_c
  direnv["direnv"]:::direnv_c
  ent["ent"]:::ent_c
  fish["fish"]:::fish_c
  fzf["fzf"]:::fzf_c
  ghostty["ghostty"]:::ghostty_c
  git["git"]:::git_c
  helix["helix"]:::helix_c
  hm_user_detect["hm-user-detect"]:::hm_user_detect_c
  den__batteries__host_aspects[/"batteries/host-aspects"\]:::den__batteries__host_aspects_c
  host_aspects_project["host-aspects-project"]:::host_aspects_project_c
  jj["jj"]:::jj_c
  justin{{"justin"}}:::justin_c
  lazygit["lazygit"]:::lazygit_c
  man["man"]:::man_c
  mcp["mcp"]:::mcp_c
  nixctl["nixctl"]:::nixctl_c
  nvim["nvim"]:::nvim_c
  os_to_host_user_justin["os-to-host"]:::os_to_host_user_justin_c
  pi_coding_agent["pi-coding-agent"]:::pi_coding_agent_c
  playwright_mcp["playwright-mcp"]:::playwright_mcp_c
  den__batteries__primary_user_justin_wrath_{{"batteries/primary-user(justin@wrath)"}}:::den__batteries__primary_user_justin_wrath__c
  primary_user_host_settings["primary-user-host-settings"]:::primary_user_host_settings_c
  sops["sops"]:::sops_c
  starship["starship"]:::starship_c
  tmux["tmux"]:::tmux_c
  den__batteries__user_shell_fish_[/"batteries/user-shell(fish)"\]:::den__batteries__user_shell_fish__c
  user_shell_host__fish["user-shell-host/fish"]:::user_shell_host__fish_c
  user_shell__justin_wrath{{"user-shell/justin@wrath"}}:::user_shell__justin_wrath_c
  user_to_host["user-to-host"]:::user_to_host_c
  utils["utils"]:::utils_c
  wallpaper["wallpaper"]:::wallpaper_c
  zellij["zellij"]:::zellij_c
  cli --> atuin
  cli --> bat
  cli --> claude_code
  cli --> devenv
  cli --> difftastic
  cli --> direnv
  cli --> ent
  cli --> fish
  cli --> fzf
  cli --> ghostty
  cli --> git
  cli --> helix
  cli --> jj
  cli --> lazygit
  cli --> man
  cli --> mcp
  cli --> nixctl
  cli --> nvim
  cli --> pi_coding_agent
  cli --> playwright_mcp
  cli --> starship
  cli --> tmux
  cli --> utils
  cli --> zellij
  den__batteries__define_user --> define_user__justin_wrath
  den__batteries__user_shell_fish_ --> user_shell__justin_wrath
  justin --> cli
  justin --> den__batteries__define_user
  justin --> den__batteries__host_aspects
  justin --> den__batteries__primary_user_justin_wrath_
  justin --> sops
  justin --> den__batteries__user_shell_fish_
  justin --> wallpaper
  end
  subgraph ctx_host_wrath["host: wrath"]
  aerospace["aerospace"]:::aerospace_c
  auto_update["auto-update"]:::auto_update_c
  ghostty_app["ghostty-app"]:::ghostty_app_c
  github_ssh["github-ssh"]:::github_ssh_c
  homebrew["homebrew"]:::homebrew_c
  host_to_hm_users["host-to-hm-users"]:::host_to_hm_users_c
  host_to_users["host-to-users"]:::host_to_users_c
  den__batteries__hostname[/"batteries/hostname"\]:::den__batteries__hostname_c
  hostname__os{{"hostname/os"}}:::hostname__os_c
  insecure_predicate["insecure-predicate"]:::insecure_predicate_c
  kanata["kanata"]:::kanata_c
  mac_apps["mac-apps"]:::mac_apps_c
  mac_desktop["mac-desktop"]:::mac_desktop_c
  macos_defaults["macos-defaults"]:::macos_defaults_c
  macwhisper["macwhisper"]:::macwhisper_c
  mutual_provider__transition_default["mutual-provider/transition-default"]:::mutual_provider__transition_default_c
  nix_homebrew["nix-homebrew"]:::nix_homebrew_c
  unfree_predicate__os{{"unfree-predicate/os"}}:::unfree_predicate__os_c
  insecure_predicate__os{{"insecure-predicate/os"}}:::insecure_predicate__os_c
  os_to_host_host_wrath["os-to-host"]:::os_to_host_host_wrath_c
  personal["personal"]:::personal_c
  unfree_predicate["unfree-predicate"]:::unfree_predicate_c
  unfree_predicate__user{{"unfree-predicate/user"}}:::unfree_predicate__user_c
  insecure_predicate__user{{"insecure-predicate/user"}}:::insecure_predicate__user_c
  den__batteries__user_aspects_all_[/"batteries/user-aspects(all)"\]:::den__batteries__user_aspects_all__c
  user_aspects_all___transition_default["user-aspects(all)/transition-default"]:::user_aspects_all___transition_default_c
  user_aspects_accept_all_["user-aspects-accept(all)"]:::user_aspects_accept_all__c
  voiceink["voiceink"]:::voiceink_c
  den__batteries__hostname --> hostname__os
  ghostty_app --> homebrew
  insecure_predicate --> insecure_predicate__os
  insecure_predicate --> insecure_predicate__user
  mac_desktop --> aerospace
  mac_desktop --> ghostty_app
  mac_desktop --> kanata
  mac_desktop --> macos_defaults
  personal --> github_ssh
  personal --> mac_apps
  personal --> nix_homebrew
  unfree_predicate --> unfree_predicate__os
  unfree_predicate --> unfree_predicate__user
  wrath --> auto_update
  wrath --> den__batteries__hostname
  wrath --> mac_desktop
  wrath --> macwhisper
  wrath --> personal
  wrath --> voiceink
  end


  classDef root fill:#c4a7e7,stroke:#c4a7e7,color:#191724,font-weight:bold
  classDef user___policy_hm_user_detect__c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-dasharray: 3 3,stroke-width:1px
  classDef aerospace_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef atuin_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
  classDef auto_update_c fill:#c4a7e7,stroke:#c4a7e7,color:#191724,stroke-width:3px
  classDef bat_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef claude_code_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
  classDef cli_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-width:3px
  classDef den__batteries__define_user_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
  classDef define_user_account_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-width:2px,stroke-dasharray: 8 4
  classDef define_user__justin_wrath_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-dasharray: 3 3,stroke-width:1px
  classDef devenv_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-width:3px
  classDef difftastic_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef direnv_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef ent_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef fish_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef fzf_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef ghostty_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-width:3px
  classDef ghostty_app_c fill:#c4a7e7,stroke:#c4a7e7,color:#191724,stroke-width:3px
  classDef git_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
  classDef github_ssh_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef helix_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-width:3px
  classDef hm_user_detect_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-width:2px,stroke-dasharray: 8 4
  classDef homebrew_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef den__batteries__host_aspects_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-width:3px
  classDef host_aspects_project_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:2px,stroke-dasharray: 8 4
  classDef host_to_hm_users_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:2px,stroke-dasharray: 8 4
  classDef host_to_users_c fill:#c4a7e7,stroke:#c4a7e7,color:#191724,stroke-width:2px,stroke-dasharray: 8 4
  classDef den__batteries__hostname_c fill:#c4a7e7,stroke:#c4a7e7,color:#191724,stroke-width:3px
  classDef hostname__os_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:2px
  classDef insecure_predicate_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
  classDef jj_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
  classDef justin_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-width:3px
  classDef kanata_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef lazygit_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef mac_apps_c fill:#c4a7e7,stroke:#c4a7e7,color:#191724,stroke-width:3px
  classDef mac_desktop_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef macos_defaults_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
  classDef macwhisper_c fill:#c4a7e7,stroke:#c4a7e7,color:#191724,stroke-width:3px
  classDef man_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
  classDef mcp_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-width:3px
  classDef mutual_provider__transition_default_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:2px,stroke-dasharray: 8 4
  classDef nix_homebrew_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef nixctl_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-width:3px
  classDef nvim_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
  classDef unfree_predicate__os_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:2px
  classDef insecure_predicate__os_c fill:#c4a7e7,stroke:#c4a7e7,color:#191724,stroke-width:2px
  classDef os_to_host_host_wrath_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:2px,stroke-dasharray: 8 4
  classDef os_to_host_user_justin_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:2px,stroke-dasharray: 8 4
  classDef personal_c fill:#c4a7e7,stroke:#c4a7e7,color:#191724,stroke-width:3px
  classDef pi_coding_agent_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef playwright_mcp_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-width:3px
  classDef den__batteries__primary_user_justin_wrath__c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-dasharray: 3 3,stroke-width:1px
  classDef primary_user_host_settings_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:2px,stroke-dasharray: 8 4
  classDef sops_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-width:3px
  classDef starship_c fill:#eb6f92,stroke:#eb6f92,color:#191724,stroke-width:3px
  classDef tmux_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef unfree_predicate_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
  classDef unfree_predicate__user_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-dasharray: 3 3,stroke-width:1px
  classDef insecure_predicate__user_c fill:#908caa,stroke:#908caa,color:#191724,stroke-dasharray: 3 3,stroke-width:1px
  classDef den__batteries__user_aspects_all__c fill:#908caa,stroke:#908caa,color:#191724,stroke-dasharray: 3 3,stroke-width:1px
  classDef user_aspects_all___transition_default_c fill:#c4a7e7,stroke:#c4a7e7,color:#191724,stroke-width:2px,stroke-dasharray: 8 4
  classDef user_aspects_accept_all__c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:2px,stroke-dasharray: 8 4
  classDef den__batteries__user_shell_fish__c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef user_shell_host__fish_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:2px,stroke-dasharray: 8 4
  classDef user_shell__justin_wrath_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-dasharray: 3 3,stroke-width:1px
  classDef user_to_host_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:2px,stroke-dasharray: 8 4
  classDef utils_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
  classDef voiceink_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
  classDef wallpaper_c fill:#f6c177,stroke:#f6c177,color:#191724,stroke-width:3px
  classDef wrath_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
  classDef zellij_c fill:#908caa,stroke:#908caa,color:#191724,stroke-width:3px
style ctx_user_justin fill:#1f1d2e,stroke:#6e6a86,stroke-width:2px
style ctx_host_wrath fill:#1f1d2e,stroke:#6e6a86,stroke-width:2px
```
