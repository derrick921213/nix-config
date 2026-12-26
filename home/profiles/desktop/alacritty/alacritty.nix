{
  pkgs,
  configLink,
  ...
}: {
  home.packages = with pkgs; [
    alacritty
  ];

  xdg.configFile."alacritty/alacritty.toml".source = configLink "common/alacritty/alacritty.toml";
}
