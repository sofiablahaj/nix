{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    gnomeExtensions.blur-my-shell
    gnomeExtensions.luminus-desktop
    gnomeExtensions.dash-to-panel
  ];
}
