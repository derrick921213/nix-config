{
  pkgs,
  lib,
  ...
}: {
  programs.joplin-desktop = {
    # Shared across darwin/linux hosts: only enable where the package builds.
    enable = lib.meta.availableOn pkgs.stdenv.hostPlatform pkgs.joplin-desktop;
  };
}
