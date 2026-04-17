{
  description = "A simple NixOwOs flake";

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

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    #nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
  };

  outputs =
    inputs@{
      nixpkgs,
      home-manager,
      auto-cpufreq,
      nixos-hardware,
      ...
    }:
    {
      inherit (nixpkgs) lib;
      nixosConfigurations = {

        thonkpad = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/thonkpad/configuration.nix
            ./users/users.nix

            nixos-hardware.nixosModules.lenovo-thinkpad-x13-amd

            auto-cpufreq.nixosModules.default

            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.extraSpecialArgs = { inherit inputs; };

              home-manager.users.sofia = import ./users/sofia.nix;
            }

            # (
            #   { nix-cachyos-kernel, ... }:
            #   {
            #     nixpkgs.overlays = [
            #       nix-cachyos-kernel.overlays.pinned
            #     ];
            #   }
            # )

          ];
        };
      };
    };
}
