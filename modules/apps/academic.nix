{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    libreoffice-qt
    qalculate-gtk
    premake5
    foliate
    thunderbird
  ];
}
