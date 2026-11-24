{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    retroarch
    libretro-core-info
    prismlauncher
  ];
}
