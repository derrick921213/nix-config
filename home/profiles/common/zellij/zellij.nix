{
  pkgs,
  configLink,
  ...
}: {
  home.packages = [pkgs.zellij];
  xdg.configFile."zellij/config.kdl".source = configLink "common/zellij/config.kdl";
}
