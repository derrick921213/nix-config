{
  self,
  inputs,
  ...
}: {
  system = "x86_64-linux";
  user = "derrick";
  profile = "desktop";
  repoPath = "/home/derrick/nix-config";
  hostip = "172.16.125.144";
  remoteBuild = true;
  diskDevice = "/dev/nvme0n1";
  extraModules = [
    (self + "/modules/nixos/firewall/firewall.nix")
    (self + "/modules/nixos/desktop/base.nix")
    (self + "/modules/nixos/desktop/greetd.nix")
    (self + "/modules/nixos/desktop/hyprland.nix")
    (self + "/modules/nixos/desktop/qtile.nix")
    (self + "/modules/nixos/filemanager/dolphin.nix")
    (self + "/modules/nixos/virtualisation/docker.nix")
    (self + "/modules/nixos/virtualisation/waydroid.nix")
    (self + "/modules/nixos/virtualisation/virt-qemu.nix")
    (self + "/modules/nixos/virtualisation/uxplay.nix")
    (self + "/modules/nixos/sound/sound-manage.nix")
    (self + "/modules/nixos/virtualisation/scrcpy.nix")
    # inputs.disko.nixosModules.disko
    # (self + "/modules/nixos/disko/btrfs.nix")
    ./hardware-configuration.nix
  ];
  trustedInterfaces = ["br-bb0edbc530c2"]; # docker compose bridge on this machine
  firewall-tags = ["ssh" "web" "maygod" "npm" "localsend" "vnc"];
  pkgsChannel = "stable";
  deployment = {
    targetHost = "172.16.125.144";
    targetUser = "derrick";
    targetPort = 22;
    buildOnTarget = true;
  };
}
