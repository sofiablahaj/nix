{ inputs, pkgs, ... }:

{
  services.xserver.enable = true;

  services.displayManager.plasma-login-manager.enable = true;
  services.desktopManager.plasma6.enable = true;

  #qt.platformTheme = "plasma";

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    discover
    konsole
    #union
    #breeze
  ];

  environment.systemPackages = [
    /*inputs.kwin-effects-forceblur.packages.${pkgs.system}.default*/
    pkgs.kdePackages.kaccounts-providers
    pkgs.kdePackages.kaccounts-integration
    pkgs.kdePackages.kcolorchooser
  ];

  programs.kde-pim.enable = true;
  programs.kdeconnect.enable = true;
}
