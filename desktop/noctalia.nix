{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  home.packages = with pkgs; [
    inputs.noctalia.packages.${stdenv.hostPlatform.system}.default
  ];

  programs.noctalia-shell.enable = true;
}
