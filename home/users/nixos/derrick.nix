{
  self,
  hostMeta,
  ...
}: {
  imports =
    [../core.nix]
    ++ import (self + "/home/layers.nix") {
      inherit self hostMeta;
      platform = "nixos";
    };
  xdg.enable = true;
  home.sessionPath = [
    "$HOME/.local/bin"
  ];
  systemd.user.startServices = "sd-switch";
}
