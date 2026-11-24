{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Video editing
    kdePackages.kdenlive
    video-trimmer

    # Image editing
    krita
    gimp3
    rawtherapee
    darktable

    # Audio and music
    tenacity
    openutau
    vital # UNFREE ?
  ];
}
