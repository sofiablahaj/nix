{
  imports = [
    ./wm/wm.nix

    ./noctalia.nix
  ];
  programs.hyprland.enable = true;
  programs.hyprland.withUWSM = true;
  services.hypridle.enable = true;
  programs.hyprlock.enable = true;
}
