{ lib, config, ... }:

with lib;
{
  options.tetoNix.secureBoot.enable = mkEnableOption "Enable secure boot with automatic key generation & enrolling";

  config = mkMerge [
    (mkIf config.tetoNix.secureBoot {
      # Secure boot
      boot.loader.limine.secureBoot.enable = true;
      boot.loader.limine.secureBoot.autoGenerateKeys = true;
      boot.loader.limine.secureBoot.autoEnrollKeys.enable = true;
    })
  ];

  # Limine
  boot.loader.limine.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Wallpaper
  boot.loader.limine.style.wallpapers = [ ../../../branding/wallpaper.jpg ];
}
