{
  self,
  inputs,
  ...
}: {
  system = "x86_64-linux";
  user = "derrick";
  hostip = "192.168.1.106";
  remoteBuild = true;
  diskDevice = "/dev/disk/by-id/scsi-0QEMU_QEMU_HARDDISK_drive-scsi0";
  extraModules = [
    inputs.disko.nixosModules.disko
    (self + "/modules/disko/btrfs.nix")
    (self + "/modules/firewall/firewall.nix")
    (self + "/modules/desktop/base.nix")
    (self + "/modules/desktop/greetd.nix")
    (self + "/modules/desktop/hyprland.nix")
    (self + "/modules/desktop/qtile.nix")
    (self + "/modules/filemanager/dolphin.nix")
    (self + "/modules/sound/sound-manage.nix")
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
