{
  configLink,
  pkgs,
  ...
}: let
  targetConfigs = ["qtile"];
in {
  # xdg.configFile."qtile" = {
  #   source = builtins.path {
  #     path = config/nixos/qtile;
  #     name = "qtile-config";
  #   };
  #   recursive = true;
  # };
  xdg.configFile = pkgs.lib.genAttrs targetConfigs (name: {
    source = configLink "nixos/${name}";
    recursive = false;
  });
}
