{lib, ...}: {
  system.defaults.NSGlobalDomain = {
    KeyRepeat = lib.mkDefault 5;
    InitialKeyRepeat = lib.mkDefault 25;
    "com.apple.swipescrolldirection" = lib.mkDefault true;
  };
}
