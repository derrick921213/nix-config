{...}: let
in {
  imports = [../core.nix];
  programs.home-manager.enable = true;
}
