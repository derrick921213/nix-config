{
  self,
  hostMeta,
  ...
}: {
  imports =
    [../core.nix]
    ++ import (self + "/home/layers.nix") {
      inherit self hostMeta;
      platform = "hm";
    };
  programs.home-manager.enable = true;
}
