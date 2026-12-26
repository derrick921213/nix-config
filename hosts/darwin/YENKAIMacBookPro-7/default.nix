{user, ...}: {
  # Raw Brewfile: nix-darwin has no `trusted:` option.
  # Refresh: brew bundle dump --taps --formula --cask --no-describe --force --file=<this file>
  homebrew.extraConfig = builtins.readFile ./Brewfile;

  # ~/.zshrc already sets up completion and the prompt.
  programs.zsh = {
    enableGlobalCompInit = false;
    promptInit = "";
  };

  # Touch ID for sudo inside tmux.
  security.pam.services.sudo_local.reattach = true;

  # Values currently in use on this machine.
  system.defaults = {
    dock.autohide = true;
    NSGlobalDomain = {
      KeyRepeat = 5;
      InitialKeyRepeat = 25;
      "com.apple.swipescrolldirection" = true;
    };
  };

  home-manager.users.${user}.imports = [./home.nix];
}
