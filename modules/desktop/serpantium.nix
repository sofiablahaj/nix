{ inputs, pkgs, ... }:
{
  programs.serpantinum.enable = true;
  environment.systemPackages = [
    inputs.serpantinum.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.serpantinum.packages.${pkgs.stdenv.hostPlatform.system}.ski
  ];
}
