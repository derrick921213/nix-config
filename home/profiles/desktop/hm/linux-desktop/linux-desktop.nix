# Linux desktop programs shared with the nixos layer.
{...}: {
  imports = [
    ../../nixos/libsecret/libsecret.nix
    ../../nixos/obs-studio/obs-studio.nix
    ../../nixos/wl-clipboard/wl-clipboard.nix
  ];
}
