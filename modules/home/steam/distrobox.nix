{ ... }:

{
  programs.distrobox = {
    enable = true;
    containers = {
      steam = {
        additional_packages = "gamescope cage protontricks steam";
        entry = true;
        image = "arch:latest";
        home = "/home/sofia/containers/steam";
        init_hooks = [
          "echo \"[multilib]
          Include = /etc/pacman.d/mirrorlist\" >> /etc/pacman.conf
          sudo pacman -S --needed base-devel
          rm -r steam-native-runtime
          git clone https://aur.archlinux.org/steam-native-runtime.git
          pacman -Q package_name > /dev/null 2>&1 || (cd ~/path/to/aur/package && makepkg -si)
          cd steam-native-runtime
          makepkg -si"
        ];
      };
    };
  };
}
