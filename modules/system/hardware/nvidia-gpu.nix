# This is untested within my NixOS config!
# Taken from https://codeberg.org/koiya/nix/src/branch/main/modules/system/nvidia.nix
{ ... }:
{

  flake.nixosModules.nvidia =
    { config, ... }:
    {
      nixpkgs.config.allowUnfree = true;

      hardware.graphics = {
        enable = true;
      };

      services = {
        xserver.videoDrivers = [ "nvidia" ];
      };

      hardware.nvidia = {
        modesetting.enable = true;
        open = true;
        nvidiaSettings = true;
        package = config.boot.kernelPackages.nvidiaPackages.latest;
      };
    };
}
