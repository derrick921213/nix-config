{
  pkgs,
  configLink,
  ...
}: {
  home.packages = [pkgs.btop];
  xdg.configFile."btop/btop.conf".source = configLink "common/btop/btop.conf";
}
