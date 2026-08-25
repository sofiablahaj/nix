{
  description = "Sofia's NixOS configuration";

  nixConfig = {
    extra-substituters = [
      "https://noctalia.cachix.org" # Noctalia shell binary cache
      "https://attic.xuyh0120.win/lantian" # Cache for nix-cachyos-kernel
      "https://cache.puppygirls.net/main" # My friend's cache
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "lantian:EeAUQ+W+6r7EtwnmYjeVwx5kOGEBpjlBfPlzGlTNvHc="
      "main:OiT7TySueZMWxt1dpP7/SVwyhOwWu4L11tm1QhT2Qd8="
    ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    helium = {
      url = "github:schembriaiden/helium-browser-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    auto-cpufreq = {
      url = "github:AdnanHodzic/auto-cpufreq";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    preservation = {
      url = "github:nix-community/preservation";
    };

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    import-tree.url = "github:vic/import-tree";
  };

  outputs =
    inputs@{
      nixpkgs,
      auto-cpufreq,
      nixos-hardware,
      nix-cachyos-kernel,
      disko,
      preservation,
      ...
    }:
    {
      nixosConfigurations = {

        thinkpad = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/thinkpad/config.nix
            ./modules/users.nix

            nixos-hardware.nixosModules.lenovo-thinkpad-x13-amd
            auto-cpufreq.nixosModules.default
            disko.nixosModules.disko
            preservation.nixosModules.default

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
