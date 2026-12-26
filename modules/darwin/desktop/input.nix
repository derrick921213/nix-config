{lib, ...}: {
  system.defaults.NSGlobalDomain = {
    KeyRepeat = lib.mkDefault 2;
    InitialKeyRepeat = lib.mkDefault 15;
    "com.apple.swipescrolldirection" = lib.mkDefault false;
  };
}
