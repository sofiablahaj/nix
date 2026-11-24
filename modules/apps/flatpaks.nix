{ inputs, ... }:

{
  imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

  services.flatpak = {
    enable = true;
    packages = [
      "org.turbowarp.TurboWarp"
      "org.zotero.Zotero"
      "org.signal.Signal"
      "com.dec05eba.gpu_screen_recorder"
      "io.github.Soundux"
    ];
  };
}
