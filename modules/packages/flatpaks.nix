{ inputs, ... }:

{
  imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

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
