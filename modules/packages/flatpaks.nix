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
      "org.gnome.gitlab.TitouanReal.Era"
      "org.zotero.Zotero"
      "com.google.Chrome" # Only needed for syncing with school computers
      "org.signal.Signal"
      "com.dec05eba.gpu_screen_recorder"
      "io.github.Soundux"
    ];
  };
}
