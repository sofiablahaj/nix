{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    protontricks.enable = true;
    #extest.enable = true; # Causing ERROR: ld.so: object '/nix/store/ -extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.

    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
    extraPackages = with pkgs; [
      gamescope
      cage
    ];
  };
  hardware.graphics.enable32Bit = true;
}
