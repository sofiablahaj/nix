{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    nvtopPackages.amd
    wireless-regdb
  ];
}
