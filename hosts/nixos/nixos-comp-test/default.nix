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
      efi.canTouchEfiVariables = true;
    };
    supportedFilesystems = ["btrfs"];
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = lib.mkIf isX86_64 true;
  };

  security.pam.services.hyprlock = {};
  security.pam.services.greetd.kwallet = {
    enable = true;
    package = pkgs.kdePackages.kwallet-pam;
  };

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
      affine
      nomacs
      vlc
      audacity
      dust
      ncdu
      atool
      bleachbit
      hardinfo2
      localsend
      clamav
      clamtk
      file
      libsecret
      dig
      yazi
      lsof
    ])
    ++ lib.optionals isX86_64 (with pkgs; [
      lutris
    ]);

  services.udev.packages = [pkgs.brightnessctl pkgs.networkmanagerapplet];
  programs.seahorse.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;
  security.pam.services.greetd.enableKwallet = true;
  security.pam.services.login.kwallet.enable = true;
  environment.variables = {
    GASKPASS = "${pkgs.kdePackages.kdialog}/bin/kdialog";
  };
  security.pki.certificateFiles = [
    ./AD_RootCA.pem
  ];
}
