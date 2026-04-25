{ flake-inputs, ... }:

{
  imports = [ flake-inputs.flatpaks.homeManagerModules.nix-flatpak ];

  services.flatpak.packages = [
    "org.gimp.GIMP"
    "org.turbowarp.TurboWarp"
  ];
}
