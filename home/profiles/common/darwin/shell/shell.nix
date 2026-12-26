{
  lib,
  hostMeta,
  ...
}: {
  programs.zsh = {
    shellAliases.mac-rebuild = "sudo darwin-rebuild switch --flake ${hostMeta.repoPath or "~/.config/nix-config"}#$(scutil --get LocalHostName)";

    profileExtra = lib.mkBefore ''
      if [[ -x /opt/homebrew/bin/brew ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
      fi
      [[ -r ~/.orbstack/shell/init.zsh ]] && source ~/.orbstack/shell/init.zsh
    '';

    # Before compinit (570).
    initContent = lib.mkOrder 550 ''
      if [[ -d /opt/homebrew/share ]]; then
        fpath=(/opt/homebrew/share/zsh/site-functions /opt/homebrew/share/zsh-completions $fpath)
      fi
    '';
  };
}
