{
  hostMeta,
  lib,
  ...
}: let
  device = hostMeta.diskDevice or (throw "hostMeta.diskDevice is required for disko");
in {
  disko.devices = {
    disk.main = {
      type = "disk";
      inherit device;
      content = {
        type = "gpt";
        partitions = {
          # BIOS boot for GRUB on legacy firmware; unused (harmless) on UEFI.
          boot = {
            size = "1M";
            type = "EF02";
            priority = 1;
          };
          ESP = {
            size = "512M";
            type = "EF00";
            content = {
              type = "filesystem";
              format = "vfat";
              mountpoint = "/boot";
            };
          };
          root = {
            size = "100%";
            content = {
              type = "btrfs";
              extraArgs = ["-f"];
              subvolumes = {
                "@root" = {mountpoint = "/";};
                "@home" = {mountpoint = "/home";};
                "@nix" = {mountpoint = "/nix";};
              };
            };
          };
        };
      };
    };
  };
}
