{
  self,
  inputs,
  ...
}: {
  system = "x86_64-linux";
  user = "derrick";
  hostip = "172.16.125.144";
  remoteBuild = true;
  diskDevice = "/dev/nvme0n1";
  extraModules = [
    (self + "/modules/firewall/firewall.nix")
    (self + "/modules/desktop/base.nix")
    (self + "/modules/desktop/greetd.nix")
    (self + "/modules/desktop/hyprland.nix")
    (self + "/modules/desktop/qtile.nix")
    (self + "/modules/filemanager/dolphin.nix")
    (self + "/modules/virtualisation/docker.nix")
    (self + "/modules/virtualisation/waydroid.nix")
    (self + "/modules/virtualisation/virt-qemu.nix")
    (self + "/modules/virtualisation/uxplay.nix")
    (self + "/modules/sound/sound-manage.nix")
    (self + "/modules/virtualisation/scrcpy.nix")
    # inputs.disko.nixosModules.disko
    # (self + "/modules/disko/btrfs.nix")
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
