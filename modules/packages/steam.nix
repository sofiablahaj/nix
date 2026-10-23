{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.steam-devices-udev-rules
  ];

  programs.steam = {
    enable = true;
    protontricks.enable = true;
    #extest.enable = true; # Causing ERROR: ld.so: object '/nix/store/ -extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.

    extraCompatPackages = with pkgs; [
      dwproton-bin
    ];
    extraPackages = with pkgs; [
      gamescope
      cage
    ];
  };

  hardware.graphics.enable32Bit = true;
  hardware.steam-hardware.enable = true;
}
