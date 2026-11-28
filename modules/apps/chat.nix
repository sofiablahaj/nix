{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    equibop # ELECTRON
    signal-desktop # ELECTRON
    #telegram-desktop
  ];
}
