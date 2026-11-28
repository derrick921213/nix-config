# Shared by every desktop NixOS host: fonts, locale, input method, audio-friendly defaults.
{pkgs, ...}: {
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    vista-fonts
    corefonts
  ];

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };
  programs.dconf.enable = true;
  security.rtkit.enable = true;

  i18n.defaultLocale = "zh_TW.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "zh_TW.UTF-8";
    LC_IDENTIFICATION = "zh_TW.UTF-8";
    LC_MEASUREMENT = "zh_TW.UTF-8";
    LC_MONETARY = "zh_TW.UTF-8";
    LC_NAME = "zh_TW.UTF-8";
    LC_NUMERIC = "zh_TW.UTF-8";
    LC_PAPER = "zh_TW.UTF-8";
    LC_TELEPHONE = "zh_TW.UTF-8";
    LC_TIME = "zh_TW.UTF-8";
  };
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-chewing
      fcitx5-m17n
      fcitx5-gtk
      qt6Packages.fcitx5-configtool
      fcitx5-tokyonight
      fcitx5-nord
    ];
  };
}
