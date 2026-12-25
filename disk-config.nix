{ lib, ... }:

{
  disko.devices.disk.main = {
    type = "disk";
    device = lib.mkDefault "/dev/vda";

    content = {
      type = "gpt";

      partitions = {
        bios-boot = {
          size = "1M";
          type = "EF02";
        };

        root = {
          size = "100%";

          content = {
            type = "filesystem";
            format = "btrfs";
            mountpoint = "/";
            mountOptions = [
              "compress=zstd:3"
              "noatime"
            ];
          };
        };
      };
    };
  };
}
