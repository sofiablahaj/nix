{
  description = "Sofia's NixOS configuration";

  nixConfig = {
    extra-substituters = [
      # Noctalia shell binary cache
      #"https://noctalia.cachix.org"
      # My friend's cache
      "https://cache.puppygirls.net/main"
      # CachyOS kernel cache
      "https://attic.xuyh0120.win/lantian"
      # Alternative kernel binary cache since lantian server is consistently down
      "https://cache.xinux.uz"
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

    hjem-impure = {
      url = "github:Rexcrazy804/hjem-impure";
      inputs.nixpkgs.follows = "";
      inputs.hjem.follows = "";
    };

    helium = {
      url = "github:amaanq/helium-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    kwin-effects-forceblur = {
      url = "github:xarblu/kwin-effects-better-blur-dx";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    iwd-nix = {
      url = "gitlab:sofiablahaj/iwd-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    inputs.bootvine = {
      url = "git+https://codeberg.org/wvhulle/bootvine";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-core.url = "github:manic-systems/nixos-core";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    import-tree.url = "github:denful/import-tree/6fcfa909614de6dd6c712db8229b8c0261791e39"; # Old commit without den bloat
    ableton-linux.url = "github:shibco/ableton-linux";
    serpantinum.url = "github:ilyamiro/serpantinum";
  };

  outputs = inputs: {
    nixosConfigurations = {
      thinkpad = inputs.nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/thinkpad/config.nix

          inputs.nixos-hardware.nixosModules.lenovo-thinkpad-x13-amd
          inputs.hjem.nixosModules.default
          inputs.nixos-core.nixosModules.default
          inputs.serpantinum.nixosModules.default
          inputs.iwd-nix.nixosModules.default
          inputs.bootvine.nixosModules.default
          { system.nixos-core.enable = true; }
          { nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ]; }
        ];
      };
    };
  };
}
