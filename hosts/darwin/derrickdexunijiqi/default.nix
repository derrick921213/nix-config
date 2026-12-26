{
  self,
  pkgs,
  ...
}: let
  auto = import (self + "/lib/auto-import.nix") {inherit self;};
in {
  imports =
    auto.importsFromDir ./.;
  environment.systemPackages = with pkgs; [iterm2];
  homebrew.casks = [
    "hammerspoon"
    "firefox"
    "iina"
    "dropshelf"
  ];

  # Overrides of the modules/darwin defaults.
  system.defaults = {
    dock.autohide = false;
    NSGlobalDomain = {
      KeyRepeat = 2;
      InitialKeyRepeat = 15;
      "com.apple.swipescrolldirection" = false;
    };
  };
}
