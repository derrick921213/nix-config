{
  pkgs,
  configLink,
  ...
}: {
  home.packages = with pkgs; [
    neovim
    rust-analyzer
    nixd
    alejandra
    rustfmt
    clippy
    cargo
    rustc
    tree-sitter
    ripgrep
    lazygit
  ];
  xdg.configFile."nvim/init.lua".source = configLink "common/nvim/init.lua";
}
