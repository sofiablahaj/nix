{ pkgs, ... }:

{
  boot.initrd.systemd.services.impermanence = {
    description = "Rollback BTRFS root subvolume";
    wantedBy = [ "initrd.target" ];

    # Use the precise device unit name
    after = [ "sys-devices-pci0000:00-0000:00:02.4-0000:02:00.0-nvme-nvme0-nvme0n1-nvme0n1p2.device" ];
    requires = [
      "sys-devices-pci0000:00-0000:00:02.4-0000:02:00.0-nvme-nvme0-nvme0n1-nvme0n1p2.device"
    ];

    before = [ "sysroot.mount" ];

    unitConfig.DefaultDependencies = "no";
    serviceConfig.Type = "oneshot";

    # Ensure necessary binaries are available within the initrd environment
    path = with pkgs; [
      btrfs-progs
      util-linux
      coreutils
      gnugrep
    ];

    script = ''
      mkdir -p /btrfs_tmp
      mount /dev/nvme0n1p2 /btrfs_tmp

      if [[ -e /btrfs_tmp/root ]]; then
          mkdir -p /btrfs_tmp/old_roots
          # Ensure 'date' and 'stat' are in the path or provided via full path if needed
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

      for i in $(find /btrfs_tmp/old_roots/ -maxdepth 1 -mtime +3); do
          delete_subvolume_recursively "$i"
      done

      btrfs subvolume create /btrfs_tmp/root
      umount /btrfs_tmp
    '';
  };
}
