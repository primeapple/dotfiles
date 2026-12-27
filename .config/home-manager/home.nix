{ config, pkgs, lib, ... }:

{
  imports = [
    ./packages.nix
  ];

  home.username = builtins.getEnv "USER";
  home.homeDirectory = builtins.getEnv "HOME";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "24.05";

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
    bat
    delta
    eza
    fd
    htop
    jq
    kopia
    neovim
    ripgrep
    starship
    yq-go
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/toni/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    EDITOR = "nvim";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  programs.fish = {
    enable = true;
    shellInit = ''
      if command -v mise >/dev/null
          mise activate fish | source
      end

      if command -v starship >/dev/null
          starship init fish | source
      end
    '';
    interactiveShellInit = ''
      set fish_greeting 'Welcome to fish 🐟'
      set fish_features qmark-noglob

      echo y | fish_config theme save kanagawa

      set -g fish_key_bindings fish_hybrid_key_bindings

      # default is 50 iirc
      set -g fish_escape_delay_ms 10

      set -g async_prompt_inherit_variables status pipestatus SHLVL CMD_DURATION fish_bind_mode COLUMNS

      if command -v bm >/dev/null
          command bm init fish | source
      end

      # autopair: event handlers that must be registered at startup.
      # All other _autopair_* functions are autoloaded from functions/
      # on first key press, not at startup.
      function _autopair_key_bindings --description "Bind autopair's keys" --on-event fish_prompt
          set --local mode insert
          set --local presets "$(bind --preset --mode insert)"

          if test -z "$presets"
              set mode default
              set presets "$(bind --preset --mode default)"
          end

          test "$presets" = "$_autopair_presets" && return

          set --global _autopair_presets $presets

          _autopair_erase_key_bindings

          for key in '(' '[' '{' '"' "'" ')' ']' '}'
              bind --user --mode $mode $key &>/dev/null && continue
              bind --mode $mode $key begin-undo-group \
                  '_autopair_dispatch set_line' self-insert \
                  '_autopair_dispatch insertion' end-undo-group
          end

          string split \n -- $presets | while read --tokenize --list tokens
              argparse --stop-nonopt preset M= -- $tokens[2..] || continue

              set --query argv[1] || continue
              set --local key $argv[1]
              set --local commands $argv[2..]

              bind --user --mode $mode $key &>/dev/null && continue

              switch "$commands"
                  case 'complete*'
                      bind --mode $mode $key \
                          '_autopair_dispatch complete' $commands \
                          '_autopair_dispatch completion'
                  case '*delete*' '*kill*'
                      bind --mode $mode $key \
                          '_autopair_dispatch set_line' $commands \
                          '_autopair_dispatch deletion'
              end
          end
      end

      function _autopair_uninstall --on-event autopair_uninstall
          _autopair_erase_key_bindings
          functions --erase (functions --all | string match -- '_autopair_*')
          set --erase _autopair_model _autopair_presets
      end
    '';
    plugins = [
        { name = "async-prompt"; src = pkgs.fishPlugins.async-prompt.src; }
    ];
  };
}
