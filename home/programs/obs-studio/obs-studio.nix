{
  pkgs,
  lib,
  ...
}: {
  programs.obs-studio = {
    # Shared across darwin/linux hosts: only enable where the package builds.
    enable = lib.meta.availableOn pkgs.stdenv.hostPlatform pkgs.obs-studio;
  };
}
