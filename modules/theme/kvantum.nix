{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    qt6Packages.qtstyleplugin-kvantum
    catppuccin-kvantum
    (pkgs.catppuccin-kvantum.override {
      variant = "mocha";
      accent = "mauve";
    })
  ];
  qt.style = "kvantum";
}
