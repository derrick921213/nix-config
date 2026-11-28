{
  self,
  inputs,
  ...
}: {
  system = "x86_64-linux";
  user = "derrick";
  hostip = "192.168.0.185";
  remoteBuild = true;
  diskDevice = "/dev/sda";
  extraModules = [
    (self + "/modules/firewall/firewall.nix")
    (self + "/modules/desktop/base.nix")
    (self + "/modules/virtualisation/docker.nix")
    inputs.disko.nixosModules.disko
    (self + "/modules/disko/btrfs.nix")
    ./hardware-configuration.nix
  ];
  firewall-tags = ["ssh" "web" "maygod" "npm"];
  pkgsChannel = "stable";
  deployment = {
    targetHost = "192.168.0.185";
    targetUser = "derrick";
    targetPort = 22;
    buildOnTarget = true;
  };
}
