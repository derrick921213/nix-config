{user, ...}: {
  # Raw Brewfile: nix-darwin has no `trusted:` option.
  # Refresh: brew bundle dump --taps --formula --cask --no-describe --force --file=<this file>
  homebrew.extraConfig = builtins.readFile ./Brewfile;

  # ~/.zshrc already sets up completion and the prompt.
  programs.zsh = {
    enableGlobalCompInit = false;
    promptInit = "";
  };

  home-manager.users.${user}.imports = [./home.nix];
}
