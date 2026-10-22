{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    adwaita-fonts
    nerd-fonts.adwaita-mono
    nerd-fonts.symbols-only
    dm-mono
    inter
  ];
}
