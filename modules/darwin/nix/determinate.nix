# Determinate Nix owns the daemon and /etc/nix/nix.conf.
# nix.settings / nix.gc from hosts/common do not apply on these hosts.
{
  lib,
  user,
  ...
}: {
  nix.enable = lib.mkForce false;
  nix.gc.automatic = lib.mkForce false;
  environment.etc."nix/nix.custom.conf".text = ''
    trusted-users = root @admin ${user}
    extra-substituters = https://nix-community.cachix.org
    extra-trusted-public-keys = nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=
  '';
}
