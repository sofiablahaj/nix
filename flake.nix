{
  description = "TetoNix versatile NixOS configuration";

  nixConfig = {
    extra-substituters = [
      "https://noctalia.cachix.org" # Noctalia shell binary cache
      "https://cache.garnix.io" # Garnix cache for many things
      "https://attic.xuyh0120.win/lantian" # Cache for nix-cachyos-kernel
      "https://cache.puppygirls.net/main" # My friend's cache
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "cache.garnix.io:CTFPyKSLcx5RMJKfLo5EEPUObbA78b0YQ2DTCJXqr9g="
      "lantian:EeAUQ+W+6r7EtwnmYjeVwx5kOGEBpjlBfPlzGlTNvHc="
      "main:OiT7TySueZMWxt1dpP7/SVwyhOwWu4L11tm1QhT2Qd8="
    ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helium = {
      url = "github:schembriaiden/helium-browser-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    auto-cpufreq = {
      url = "github:Zamanhuseyinli/auto-cpufreq-rust";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
    nixcord.url = "github:FlameFlag/nixcord";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    impermanence.url = "github:nix-community/impermanence";
    import-tree.url = "github:vic/import-tree";
    bwm.url = "github:dy-tea/bwm";
  };

  outputs =
    inputs@{
      nixpkgs,
      home-manager,
      auto-cpufreq,
      nixos-hardware,
      nix-cachyos-kernel,
      impermanence,
      disko,
      nix-flatpak,
      sops-nix,
      plasma-manager,
      ...
    }:
    {
      nixosConfigurations = {

        thonkpad = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/thonkpad/configuration.nix
            ./users/users.nix

            nixos-hardware.nixosModules.lenovo-thinkpad-x13-amd # TODO modularise into thonkpad/configuration.nix
            auto-cpufreq.nixosModules.default
            impermanence.nixosModules.impermanence
            disko.nixosModules.disko
            #inputs.plasma-manager.homeModules.plasma-manager # Causing error: The option `home' does not exist. Definition values: In `/nix/store/-source/modules/apps/okular.nix':

            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.extraSpecialArgs = { inherit inputs; };
              home-manager.extraSpecialArgs.flake-inputs = inputs;

              home-manager.users.sofia = import ./users/sofia/home.nix;
            }

            {
              nixpkgs.overlays = [
                nix-cachyos-kernel.overlays.pinned
              ];
            }

          ];
        };
      };
    };
}
