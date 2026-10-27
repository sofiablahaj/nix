{
  description = "Sofia's NixOS configuration";

  nixConfig = {
    extra-substituters = [
      #"https://noctalia.cachix.org" # Noctalia shell binary cache
      "https://cache.puppygirls.net/main" # My friend's cache
      #"https://attic.xuyh0120.win/lantian" # CachyOS kernel cache
      "https://cache.xinux.uz" # Alternative kernel binary cache since lantian server is consistently down
    ];
    extra-trusted-public-keys = [
      #"noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "main:OiT7TySueZMWxt1dpP7/SVwyhOwWu4L11tm1QhT2Qd8="
      #"lantian:EeAUQ+W+6r7EtwnmYjeVwx5kOGEBpjlBfPlzGlTNvHc="
      "cache.xinux.uz:BXCrtqejFjWzWEB9YuGB7X2MV4ttBur1N8BkwQRdH+0="
    ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-master.url = "github:NixOS/nixpkgs";

    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helium = {
      url = "github:amaanq/helium-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    /*
      kwin-effects-forceblur = {
        url = "github:taj-ny/kwin-effects-forceblur";
        inputs.nixpkgs.follows = "nixpkgs";
      };
    */

    iwqt.url = "path:packages/iwqt";

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    import-tree.url = "github:denful/import-tree/6fcfa909614de6dd6c712db8229b8c0261791e39";
  };

  outputs =
    inputs@{ ... }:
    {
      nixosConfigurations = {
        thinkpad = inputs.nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/thinkpad/config.nix

            inputs.nixos-hardware.nixosModules.lenovo-thinkpad-x13-amd
            inputs.hjem.nixosModules.default
            # Sgnfcantly clan cd bt ds nt k
            # { nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ]; }
            {
              nixpkgs.overlays = [
                inputs.nix-cachyos-kernel.overlays.pinned
              ];
            }
          ];
        };
      };
    };
}
