{ config, pkgs, inputs, ... }:

{
  imports = [
    (import ./desktop/sway.nix {inherit config pkgs;})
  ];

  home.username = "sofia";
  home.homeDirectory = "/home/sofia";

  home.packages = with pkgs; [
    hyfetch
    fastfetch
    macchina
    xz
    p7zip
    ripgrep
    eza
    fzf
    aria2
    nix-output-monitor
    btop
    fd
    keepassxc
    inputs.helium.packages.${system}.default
  ];

  programs.git = {
    enable = true;
    userName = "sofiablahaj";
    userEmail = "sofiablahaj@proton.me";
  };
  
  programs.foot = {
    enable = true;
    settings = {
      main = {
        font = "AdwaitaMono Nerd Font:size=12";
      };
    };
  };

  programs.fish.shellAliases = {
    n = "nom";
    s = "eza";
    h = "nvim";
    nr = "sudo nixos-rebuild switch";
  };

  programs.ssh = {
    enable = true;
  };

  home.stateVersion = "25.11"; # dont change
}
