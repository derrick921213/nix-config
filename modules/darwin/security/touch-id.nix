{lib, ...}: {
  security.pam.services.sudo_local = {
    touchIdAuth = lib.mkDefault true;
    # Touch ID for sudo inside tmux.
    reattach = lib.mkDefault true;
  };
}
