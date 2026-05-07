{ ... }:

{
  # Limine
  boot.loader.limine.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Secure boot
  boot.loader.limine.secureBoot.enable = true;
  boot.loader.limine.secureBoot.autoGenerateKeys = true;
  boot.loader.limine.secureBoot.autoEnrollKeys.enable = true;

  # Wallpaper
  boot.loader.limine.style.wallpapers = [ ../../../branding/wallpaper.jpg ];
}
