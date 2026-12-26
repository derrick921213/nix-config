{
  pkgs,
  configLink,
  ...
}: {
  home.packages = with pkgs; [
    wezterm
  ];
  xdg.configFile."wezterm/wezterm.lua".source = configLink "common/wezterm/wezterm.lua";
}
