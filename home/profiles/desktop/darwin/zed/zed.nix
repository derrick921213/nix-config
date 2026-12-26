{configLink, ...}: {
  # The app itself comes from Homebrew. Link only this file: ~/.config/zed also
  # holds conversations and temp files that must not end up in the repo.
  xdg.configFile."zed/settings.json".source = configLink "darwin/zed/settings.json";
}
