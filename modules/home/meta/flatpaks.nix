{ flake-inputs, ... }:

{
  imports = [ flake-inputs.nix-flatpak.homeManagerModules.nix-flatpak ];

  services.flatpak = {
    enable = true;
    packages = [
      "org.gimp.GIMP"
      "org.turbowarp.TurboWarp"
      #"com.valvesoftware.Steam"
      "com.rustdesk.RustDesk"
    ];
  };
}
