{ pkgs, ... }:

{
  boot.plymouth.enable = true;
  boot.plymouth.theme = "deusex";

  environment.systemPackages = with pkgs; [
    kdePackages.plymouth-kcm
    adi1090x-plymouth-themes
  ];
}
