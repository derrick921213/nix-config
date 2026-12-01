{
  pkgs,
  lib,
  ...
}: {
  home.packages = with pkgs;
    [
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
    ]
    ++ lib.optional pkgs.stdenv.isLinux wl-clipboard;
  home.file.".config/nvim/init.lua".source = ./init.lua;
}
