{ inputs, pkgs, lib, ... }:

{
  imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

  services.flatpak = {
    enable = true;
    packages = [
      "org.turbowarp.TurboWarp" # ELECTRON
      "org.zotero.Zotero"
      "io.github.Soundux"
      "net.mkiol.SpeechNote"
      "net.mkiol.SpeechNote.Addon.amd"
      #rec {
      #    appId = "studio.tenzen.Photon";
      #    sha256 = lib.fakeHash;
      #    bundle = "${pkgs.fetchurl {
      #      url = "https://tenzen.studio/api/v1/photon/download?platform=linux&arch=x64&kind=flatpak";
      #      inherit sha256;
      #    }}";
      #  }
    ];
  };
}
