{lib, ...}: {
  system.defaults = {
    finder.AppleShowAllExtensions = lib.mkDefault true;
    NSGlobalDomain.AppleShowAllExtensions = lib.mkDefault true;
  };
}
