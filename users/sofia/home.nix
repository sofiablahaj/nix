{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ../modules/desktop/sway.nix
    ../modules/apps/helium.nix
    ../modules/apps/ollama.nix
    ../modules/apps/discord.nix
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

  programs.fish.shellAliases = {
    s = "eza";
    h = "nvim";
    nr = "sudo nixos-rebuild switch";
  };

  programs.ssh = {
    enable = true;
  };

  home.stateVersion = "25.11"; # dont change
}
