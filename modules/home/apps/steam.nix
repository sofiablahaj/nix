{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    package = pkgs.millennium-steam;
    protontricks.enable = true;
    extest.enable = true;

    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
    extraPackages = with pkgs; [
      gamescope
      cage
    ];
  };
}
