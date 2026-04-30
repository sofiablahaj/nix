{
  pkgs,
  flake-inputs,
  ...
}:

{
  imports = [
    ../../modules/home/desktop/sway.nix
    ../../modules/home/meta/gaming.nix
    ../../modules/home/meta/cli-packages.nix
    ../../modules/home/meta/gui-packages.nix

    ../../modules/home/meta/flatpaks.nix
    flake-inputs.nix-flatpak.homeManagerModules.nix-flatpak
  ];

  home.username = "sofia";
  home.homeDirectory = "/home/sofia";

  home.packages = with pkgs; [
    telegram-desktop
  ];

  programs.git = {
    enable = true;
    settings.user.name = "sofiablahaj";
    settings.user.email = "sofiablahaj@proton.me";
  };

  programs.ssh = {
    enable = true;
  };
  services.ssh-agent.enable = true;

  home.stateVersion = "25.11"; # dont change
}
