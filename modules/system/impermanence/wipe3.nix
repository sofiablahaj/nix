{ pkgs, ... }:

{
  boot.initrd.systemd.services.impermanence = {
    description = "Rollback BTRFS root subvolume";
    wantedBy = [ "initrd.target" ];

    after = [ "sys-devices-pci0000:00-0000:00:02.4-0000:02:00.0-nvme-nvme0-nvme0n1-nvme0n1p2.device" ];
    requires = [
      "sys-devices-pci0000:00-0000:00:02.4-0000:02:00.0-nvme-nvme0-nvme0n1-nvme0n1p2.device"
    ];

    before = [ "sysroot.mount" ];

    unitConfig.DefaultDependencies = "no";
    serviceConfig.Type = "oneshot";

    environment = {
      PATH =
        "/bin:"
        + pkgs.lib.makeBinPath [
          pkgs.btrfs-progs
          pkgs.util-linux
          pkgs.busybox
          pkgs.gnugrep
          pkgs.findutils
        ];
    };

    script = ''
      mkdir -p /btrfs_tmp
      mount /dev/nvme0n1p2 /btrfs_tmp

      if [[ -e /btrfs_tmp/root ]]; then
          mkdir -p /btrfs_tmp/old_roots
          timestamp=$(date --date="@$(stat -c %Y /btrfs_tmp/root)" "+%Y-%m-%-d_%H:%M:%S")
          mv /btrfs_tmp/root "/btrfs_tmp/old_roots/$timestamp"
      fi

      delete_subvolume_recursively() {
          IFS=$'\n'
          for i in $(btrfs subvolume list -o "$1" | cut -f 9- -d ' '); do
              delete_subvolume_recursively "/btrfs_tmp/$i"
          done
          btrfs subvolume delete "$1"
      }

      if [ -d /btrfs_tmp/old_roots ]; then
          for i in $(find /btrfs_tmp/old_roots/ -maxdepth 1 -mtime +3); do
              if [ "$i" != "/btrfs_tmp/old_roots/" ]; then
                  delete_subvolume_recursively "$i"
              fi
          done
      fi

      btrfs subvolume create /btrfs_tmp/root
      umount /btrfs_tmp
    '';
  };
}
