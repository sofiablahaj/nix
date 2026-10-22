{ pkgs, ... }:

{
  virtualisation.libvirtd = {
    enable = true;
    onBoot = "ignore";
    dbus.enable = true;
    qemu.package = pkgs.qemu;
  };
  programs.virt-manager.enable = true;

  virtualisation.waydroid.enable = true;
}
