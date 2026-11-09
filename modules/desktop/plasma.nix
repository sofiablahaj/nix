{ inputs, pkgs, ... }:

{
  services.xserver.enable = true;

  services.displayManager.plasma-login-manager.enable = true;
  services.desktopManager.plasma6 = {
    enable = true;
    enableQt5Integration = false;
  };

  #qt.platformTheme = "plasma";

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    #discover
    konsole
    #union
    #breeze
    plasma-welcome
    elisa
    kate
    plasma-systemmonitor
  ];

  environment.systemPackages = [
    inputs.kwin-effects-forceblur.packages.${pkgs.system}.default
    pkgs.kdePackages.kaccounts-providers
    pkgs.kdePackages.kaccounts-integration
    pkgs.kdePackages.kcolorchooser
    pkgs.kdePackages.plasma-sdk
  ];

  programs.kde-pim.enable = true;
  programs.kdeconnect.enable = true;
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  services.orca.enable = false;
}
