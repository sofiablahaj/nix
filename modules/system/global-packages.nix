{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    neovim
    fish
    bat
    zellij
  ];
}
