{
  networking.networkmanager.enable = false;
  networking.useNetworkd = true;
  services.resolved.enable = true;
  systemd.network.enable = true;

  networking.wireless.iwd.enable = true;
  networking.wireless.iwd.settings = {
    Network = {
      EnableIPv6 = true;
      RoutePriorityOffset = 300;
    };
    Settings = {
      AutoConnect = true;
    };
  };
}
