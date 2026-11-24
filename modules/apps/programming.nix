{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    #vscodium
    zed-editor
    clang
    clang-tools
    meson
    xwin
    gitnuro
  ];
}
