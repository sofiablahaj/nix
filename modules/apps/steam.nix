{ pkgs, lib, ... }:

{
  nixpkgs.config.allowUnfreePredicate = pkg:
  builtins.elem (lib.getName pkg) [
    "steam"
    "steam-unwrapped"
  ];

  environment.systemPackages = with pkgs; [
    steam-devices-udev-rules
    steamtinkerlaunch
  ];

  programs.steam = {
    enable = true;
    protontricks.enable = true;
    extest.enable = true;

    extraCompatPackages = with pkgs; [
      dwproton-bin
      proton-ge-bin
    ];
    extraPackages = with pkgs; [
      gamescope
      cage
    ];
  };

  hardware.graphics.enable32Bit = true;
  hardware.steam-hardware.enable = true;
}
