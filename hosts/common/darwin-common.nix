# Baseline for every macOS host. Optional features live in modules/darwin
# and are picked per host through meta.extraModules.
{
  inputs,
  user,
  ...
}: {
  imports = [
    ./core.nix
    inputs.home-manager-unstable.darwinModules.home-manager
  ];

  system = {
    stateVersion = 6;
    primaryUser = user;
  };

  nix.gc.interval = {
    Weekday = 0;
    Hour = 3;
    Minute = 0;
  };
}
