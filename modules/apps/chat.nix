{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    equibop
    telegram-desktop
  ];
}
