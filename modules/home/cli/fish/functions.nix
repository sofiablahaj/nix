{ ... }:

{
  programs.fish.functions = {
    tetonix = {
      body = ''
        if test "$argv[1]" = "rebuild"
          sudo mount /dev/nvme0n1p1 /boot
          nh os switch --flake /home/sofia/nix
          sudo umount /boot
        else if test "$argv[1]" = "boot"
          sudo mount /dev/nvme0n1p1 /boot
          nh os boot --flake /home/sofia/nix
          sudo umount /boot
        else if test "$argv[1]" = "upgrade"
          sudo mount /dev/nvme0n1p1 /boot
          nix flake update
          nh os switch --flake /home/sofia/nix
          sudo umount /boot
        else if test "$argv[1]" = "clean"
          nh clean all
          sudo nix-collect-garbage -d
      '';
    };
  };
}
