{
  config,
  lib,
  pkgs,
  user,
  ...
}: let
  isX86_64 = pkgs.stdenv.hostPlatform.isx86_64;
in {
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = false;
    };
  };

  fileSystems."/" = lib.mkDefault {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
    options = ["noatime"];
  };

  fileSystems."/boot" = lib.mkDefault {
    device = "/dev/disk/by-label/ESP";
    fsType = "vfat";
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = lib.mkIf isX86_64 true;
  };

  security.pam.services.hyprlock = {};

  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  users.users.${user}.extraGroups = ["video" "audio"];

  virtualisation.vmware.guest = {
    enable = true;
    headless = false;
  };

  environment.systemPackages =
    (with pkgs; [
      vim
      wget
      brightnessctl
      pavucontrol
      pasystray
      pamixer
      stirling-pdf
      affine
      xournalpp
      kdePackages.okular
      kdePackages.gwenview
      kdePackages.kwave
      kdePackages.k3b
      kdePackages.kwallet
      kdePackages.kwallet-pam
      kdePackages.kwalletmanager
      nomacs
      vlc
      audacity
      dust
      ncdu
      atool
      qbittorrent-enhanced
      rclone
      rclone-ui
      rclone-browser
      bleachbit
      hardinfo2
      localsend
      clamav
      clamtk
      networkmanagerapplet
      file
      xdg-utils
      shared-mime-info
      kdePackages.polkit-kde-agent-1
      libsecret
    ])
    ++ lib.optionals isX86_64 (with pkgs; [
      bottles
      lutris
    ]);

  services.udev.packages = [pkgs.brightnessctl pkgs.networkmanagerapplet];
  # services.gnome.gnome-keyring.enable = true;
}
