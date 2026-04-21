{
  description = "NixOS top-level flake";

  nixConfig = {
    extra-substituters = [
      "https://noctalia.cachix.org" # Noctalia shell binary cache
      "https://cache.garnix.io" # Garnix cache for many things
      "https://attic.xuyh0120.win/lantian" # Cache for nix-cachyos-kerne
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

    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";
    nixcord.url = "github:FlameFlag/nixcord";

    # Millennium dependencies
    millennium-src = {
      url = "github:SteamClientHomebrew/Millennium/1bc62c94a06f25f7e8d7e269f11cd968cf576bff";
      flake = false;
    };

    zlib-src.url = "github:zlib-ng/zlib-ng/2.2.5";
    luajit-src.url = "github:SteamClientHomebrew/LuaJIT/v2.1";
    luajson-src.url = "github:SteamClientHomebrew/LuaJSON/0c1fabf07c42f3907287d1e4f729e0620c1fe6fd";
    minhook-src.url = "github:TsudaKageyu/minhook/v1.3.4";
    mini-src.url = "github:metayeti/mINI/0.9.18";
    websocketpp-src.url = "github:zaphoyd/websocketpp/0.8.2";
    fmt-src.url = "github:fmtlib/fmt/12.0.0";
    json-src.url = "github:nlohmann/json/v3.12.0";
    libgit2-src.url = "github:libgit2/libgit2/v1.9.1";
    minizip-src.url = "github:zlib-ng/minizip-ng/4.0.10";
    curl-src.url = "github:curl/curl/curl-8_13_0";
    incbin-src.url = "github:graphitemaster/incbin/22061f51fe9f2f35f061f85c2b217b55dd75310d";
    asio-src.url = "github:chriskohlhoff/asio/asio-1-30-0";

    abseil-src.url = "github:abseil/abseil-cpp/20240722.0";
    re2-src.url = "github:google/re2/2025-11-05";

    zlib-src.flake = false;
    luajit-src.flake = false;
    luajson-src.flake = false;
    minhook-src.flake = false;
    mini-src.flake = false;
    websocketpp-src.flake = false;
    fmt-src.flake = false;
    json-src.flake = false;
    libgit2-src.flake = false;
    minizip-src.flake = false;
    curl-src.flake = false;
    incbin-src.flake = false;
    asio-src.flake = false;

    abseil-src.flake = false;
    re2-src.flake = false;

    millennium.url = "github:SteamClientHomebrew/Millennium?dir=packages/nix";

    millennium.inputs = {
      # Need to define all inputs manually to remove ?shallow=true because Millennium does not work with Lix
      millennium-src.follows = "millennium-src";
      zlib-src.follows = "zlib-src";
      luajit-src.follows = "luajit-src";
      luajson-src.follows = "luajson-src";
      minhook-src.follows = "minhook-src";
      websocketpp-src.follows = "websocketpp-src";
      fmt-src.follows = "fmt-src";
      json-src.follows = "json-src";
      libgit2-src.follows = "libgit2-src";
      curl-src.follows = "curl-src";
      incbin-src.follows = "incbin-src";
      asio-src.follows = "asio-src";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      home-manager,
      auto-cpufreq,
      nixos-hardware,
      nix-cachyos-kernel,
      plasma-manager,
      ...
    }:
    {
      nixosConfigurations = {

        thonkpad = nixpkgs.lib.nixosSystem {
          modules = [
            ./hosts/thonkpad/configuration.nix
            ./users/users.nix

            inputs.plasma-manager.homeModules.plasma-manager
            nixos-hardware.nixosModules.lenovo-thinkpad-x13-amd # TODO modularise into thonkpad/configuration.nix
            auto-cpufreq.nixosModules.default

            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.extraSpecialArgs = { inherit inputs; };

              home-manager.users.sofia = import ./users/sofia/home.nix;
            }

            {
              nixpkgs.overlays = [
                nix-cachyos-kernel.overlays.pinned
                inputs.millennium.overlays.default
              ];
            }

          ];
        };
      };
    };
}
