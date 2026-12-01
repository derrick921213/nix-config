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

  # Secrets: edit with `sops secrets/common/secrets.yaml`; recipients in .sops.yaml.
  # Each host decrypts with its own SSH host key (converted to age).
  sops = {
    defaultSopsFile = self + "/secrets/common/secrets.yaml";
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
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIARlfeggQFQd7QZi/fjWrPxlYycX6AmmEfd193bCXKY2 Derrick"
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
