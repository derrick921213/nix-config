# Fresh Macs: Homebrew itself is pinned by nix-homebrew.
# WARNING: cleanup = "zap" removes everything that is not declared.
{
  config,
  inputs,
  user,
  ...
}: {
  imports = [inputs.nix-homebrew.darwinModules.nix-homebrew];

  nix-homebrew = {
    enable = true;
    enableRosetta = true;
    user = user;
    taps = {
      "homebrew/homebrew-core" = inputs.homebrew-core;
      "homebrew/homebrew-cask" = inputs.homebrew-cask;
    };
    autoMigrate = true;
    mutableTaps = false;
  };

  homebrew = {
    enable = true;
    onActivation = {
      cleanup = "zap";
      autoUpdate = true;
      upgrade = true;
    };
    global.autoUpdate = true;
    taps = builtins.attrNames config.nix-homebrew.taps;
    brews = [];
    casks = [];
    masApps = {};
  };
}
