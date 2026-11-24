{ inputs, pkgs, lib, ... }:

{
  services.xserver.enable = false;
  programs.xwayland.enable = lib.mkForce false;

  services.displayManager.plasma-login-manager.enable = true;
  services.desktopManager.plasma6 = {
    enable = true;
    enableQt5Integration = false;
  };

  #qt.platformTheme = "plasma";

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    discover
    konsole
    #union
    #breeze
    plasma-welcome
    elisa
    kate
    plasma-systemmonitor
    khelpcenter
    krdc
    plasma-browser-integration
    kwin-x11
  ];

  environment.systemPackages = with pkgs.kdePackages; [
    inputs.kwin-effects-forceblur.packages.${pkgs.system}.default
    kaccounts-providers
    kaccounts-integration
    kcolorchooser
    plasma-sdk
  ];

  programs.kde-pim.enable = false;
  programs.kdeconnect.enable = true;
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  services.orca.enable = false;
}
