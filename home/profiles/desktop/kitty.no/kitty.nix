{
  pkgs,
  configLink,
  ...
}: {
  home.packages = with pkgs; [
    kitty
  ];
  xdg.configFile."kitty/kitty.conf".source = configLink "common/kitty/kitty.conf";
}
