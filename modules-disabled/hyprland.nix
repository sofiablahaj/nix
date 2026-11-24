{ ... }:

{
  # hyprland
  programs.hyprland.enable = true;
  programs.hyprland.withUWSM = true;

  # hypr utils
  services.hypridle.enable = true;
  programs.hyprlock.enable = true;

  # Misc
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
