{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    mako
    waybar
    fuzzel
  ];
}
