{ pkgs, ... }:

{
  # Packages installed at the system-level! Should only be used for important utilities used when acting as root
  environment.systemPackages = with pkgs; [
    git
    neovim
    fish
    bat
    zellij
    autoPatchelfHook
    wl-clipboard-rs
  ];
}
