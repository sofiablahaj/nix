{ pkgs, ... }:

{
  qt.enable = true;
  qt.style.package = pkgs.darkly;
}
