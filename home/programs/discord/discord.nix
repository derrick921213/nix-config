{
  pkgs,
  lib,
  ...
}: {
  programs.discord = {
    # Shared across darwin/linux hosts: only enable where the package builds.
    enable = lib.meta.availableOn pkgs.stdenv.hostPlatform pkgs.discord;
  };
}
