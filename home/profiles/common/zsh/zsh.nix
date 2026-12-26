{
  lib,
  pkgs,
  ...
}: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    historySubstringSearch.enable = true;

    oh-my-zsh = {
      enable = true;
      theme = "ys";
      plugins = [
        "git"
        "docker"
        "kubectl"
        "rust"
        "node"
        "composer"
      ];
    };

    shellAliases = {
      ls = "eza --icons --group-directories-first";
      ll = "eza -l --git --icons auto";
      la = "eza -la --git --icons auto";
      lt = "eza --tree";
      tl = "tree --du -h -L";
      cat = "bat";
      g = "git";
      k = "kubectl";
      py = "python3";
      git_fab = "git_fetch_all_branches";
      setup = "mygitcommand";
    };

    envExtra = ''
      if [ -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
        . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
      elif [ -e /etc/profile.d/nix.sh ]; then
        . /etc/profile.d/nix.sh
      fi
      export EDITOR=nvim
      #export RUST_BACKTRACE=1

      # Private, machine-local environment; not managed by Nix.
      [ -r "$HOME/.zshenv.local" ] && . "$HOME/.zshenv.local"
    '';

    initContent = lib.mkMerge [
      # Before compinit (570) and oh-my-zsh (800).
      (lib.mkOrder 550 ''
        ZSH_DISABLE_COMPFIX="true"
        fpath=($HOME/.zsh/completions $fpath)
      '')
      (builtins.readFile ./init.zsh)
      # Installers cannot append to the read-only ~/.zshrc; use this file.
      (lib.mkOrder 1500 ''
        [[ -r "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
      '')
    ];
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
    config.global = {
      load_dotenv = true;
      log_filter = "^$";
    };
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  home.packages = with pkgs; [
    eza #instead ls
    bat # instead cat
    zsh-completions
  ];
}
