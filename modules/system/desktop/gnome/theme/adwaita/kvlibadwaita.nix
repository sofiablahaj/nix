{ pkgs, ... }:

{
  qt.kvantum = {
    enable = true;
    settings.General.theme = "KvLibadwaita";
    themes = with pkgs; [
      #catppuccin-kvantum
    ];
  };
}
