# Baseline for every NixOS host (desktop or server).
# Desktop-only bits live in modules/desktop/base.nix.
{
  config,
  inputs,
  self,
  user,
  ...
}: {
  imports = [
    ./core.nix
    inputs.nix-ld.nixosModules.nix-ld
    inputs.sops-nix.nixosModules.sops
  ];

  # Secrets: edit with `sops secrets/secrets.yaml`; recipients in .sops.yaml.
  # Each host decrypts with its own SSH host key (converted to age).
  sops = {
    defaultSopsFile = self + "/secrets/secrets.yaml";
    age.sshKeyPaths = ["/etc/ssh/ssh_host_ed25519_key"];
    # Decrypted before users are created, into /run/secrets-for-users.
    secrets."user-password".neededForUsers = true;
  };

  users.users.${user} = {
    description = user;
    isNormalUser = true;
    extraGroups = ["networkmanager" "wheel"];
    hashedPasswordFile = config.sops.secrets."user-password".path;
    openssh.authorizedKeys.keys = [
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQCq3fqTChvwq6LS6MgIhUHtIAeTIt8NYtWLWeFM4fv0uqHBR8RGBpQICxUmhfuW4cIX3DfCTSlrmgStjQKJUGfR9LHHAJZfRc7eKlWDmj4h6Pfez+cv+dZp7i6FW4PbbKa5u0DnZqoUcjqsPBAW/xnNrKuFso2GBQDVL/ynvvwp/8o+wHUR5f4n6Gshy2uFTx35gtEXLMd/BA+I7scKch11R2QwYwWoTicl2ZIVYrS3H8fCmL/ecNaYuxAv/ilD4JPbthM3zxhid6CV/yR5cDG0slit69NX3EmHBmvmoPzRF0b6OICOfn7aqEqAk/mMkxrpRMpqC53QwRATRwWzDuzqd7NiLV9hVZ+uAuT6Dp/1BzgX8iEVN7rGsMKa5mdq+mlSdJ6dNeXKbgpTw931yz5aYp6pn1sBaWhP0dqqe34xddsmeJ5MBYSGkgyfz0+0gwErZ0UgryZ/i8zFKJfj4qf2EHzTyBfYGSPQ8JphCYL74n96ElpcFrEDVJK5FFOJUQ8= derrick@derrickdeMacBook-Pro.local"
    ];
  };

  # NOTE: NOPASSWD for the main user makes wheelNeedsPassword moot; kept as-is (used by deploy-rs/colmena).
  security.sudo = {
    enable = true;
    execWheelOnly = false;
    wheelNeedsPassword = true;
    extraRules = [
      {
        users = [user];
        host = "ALL";
        runAs = "ALL:ALL";
        commands = [
          {
            command = "ALL";
            options = ["NOPASSWD"];
          }
        ];
      }
    ];
  };

  networking.networkmanager.enable = true;
  services.resolved.enable = true;
  services.openssh = {
    enable = true;
    settings.PermitRootLogin = "no";
  };
  programs.nix-ld.dev.enable = true;
  # system.stateVersion: set once in lib/mkHost.nix (override via meta.stateVersion).
}
