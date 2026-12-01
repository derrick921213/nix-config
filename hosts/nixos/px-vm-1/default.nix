{pkgs, ...}: {
  # Proxmox VM boots SeaBIOS: GRUB on the EF02 partition (disko fills grub.devices).
  boot.loader.grub.enable = true;
  boot.supportedFilesystems = ["btrfs"];

  services.qemuGuest.enable = true;
  services.spice-vdagentd.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    git
  ];
}
