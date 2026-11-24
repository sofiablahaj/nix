{ inputs, pkgs, ... }:

{
  services.xserver.enable = false;
  programs.xwayland.enable = true;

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
    #kwin-x11
  ];

  environment.systemPackages = with pkgs.kdePackages; [
    inputs.kwin-effects-forceblur.packages.${pkgs.system}.default
    kaccounts-providers
    kaccounts-integration
    kcolorchooser
    plasma-sdk
    korganizer
    kdepim-addons
    akonadi-calendar
  ];

  programs.kde-pim.enable = true;
  programs.kdeconnect.enable = true;
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  services.orca.enable = false;
}
