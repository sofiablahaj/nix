{ pkgs, ... }:

{
  virtualisation.podman.enable = true;
  programs.distrobox = {
    enable = true;
    containers = {
      darling = {
        additional_packages = "cmake clang bison flex xz-utils libfuse-dev libudev-dev pkg-config \
        libc6-dev-i386 libcap2-bin git git-lfs libglu1-mesa-dev libcairo2-dev \
        libgl1-mesa-dev libtiff5-dev libfreetype6-dev libxml2-dev libegl1-mesa-dev libfontconfig1-dev \
        libbsd-dev libxrandr-dev libxcursor-dev libgif-dev libpulse-dev libavformat-dev libavcodec-dev \
        libswresample-dev libdbus-1-dev libxkbfile-dev libssl-dev llvm-dev libvulkan-dev \
        libcurl4-openssl-dev libedit-dev git-lfs";
        entry = true;
        image = "debian:13";
        home = "/home/sofia/containers/darling";
        init_hooks = [
          "
          if [ -d \"~/darling\" ];
          else;
          cd ~
          GIT_CLONE_PROTECTION_ACTIVE=false git clone --recursive https://github.com/darlinghq/darling.git
          cd darling
          tools/uninstall
          mkdir build && cd build
          cmake ..
          make
          sudo make install
          fi
          "
        ];
      };
    };
  };
}
