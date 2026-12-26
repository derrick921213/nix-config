{
  self,
  inputs,
  ...
}: {
  system = "x86_64-linux";
  user = "derrick";
  profile = "desktop";
  repoPath = "/home/derrick/nix-config";
  hostip = "192.168.1.106";
  remoteBuild = true;
  diskDevice = "/dev/disk/by-id/scsi-0QEMU_QEMU_HARDDISK_drive-scsi0";
  extraModules = [
    inputs.disko.nixosModules.disko
    (self + "/modules/nixos/disko/btrfs.nix")
    (self + "/modules/nixos/firewall/firewall.nix")
    (self + "/modules/nixos/desktop/base.nix")
    (self + "/modules/nixos/desktop/greetd.nix")
    (self + "/modules/nixos/desktop/hyprland.nix")
    (self + "/modules/nixos/desktop/qtile.nix")
    (self + "/modules/nixos/filemanager/dolphin.nix")
    (self + "/modules/nixos/sound/sound-manage.nix")
    ./hardware-configuration.nix
  ];
  firewall-tags = ["ssh"];
  pkgsChannel = "stable";
  deployment = {
    targetHost = "192.168.1.106";
    targetUser = "derrick";
    targetPort = 22;
    buildOnTarget = true;
  };
}
