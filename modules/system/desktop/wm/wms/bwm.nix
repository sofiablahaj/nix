{ pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs; [
    inputs.bwm.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
