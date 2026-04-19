{
  # Disable default NetworkManager stack
  networking.networkmanager.enable = false;
  networking.dhcpcd.enable = false;

  # Enable dnscrypt-proxy for DNS
  services.dnscrypt-proxy = {
    enable = true;
    settings = {
      require_dnssec = true;
      require_nolog = true;
      http3 = true;
      timeout = 5000;
      bootstrap_resolvers = [
        "9.9.9.11:53"
        "8.8.8.8:53"
        "1.1.1.1:53"
        "114.114.114.114:53"
      ];
      #blocked_names = [
      #];
      #monitoring_ui = {
      #  enabled = true;
      #};
    };
  };

  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable iwd
  networking.wireless.iwd.enable = true;
  networking.wireless.iwd.settings = {
    General = {
      EnableNetworkConfiguration = true; # Use iwd for DHCP instead of networkd
    };
    Network = {
      EnableIPv6 = true;
      RoutePriorityOffset = 300;
    };
    Settings = {
      AutoConnect = true;
      AddressRandomization = "network"; # Randomise MAC address per-network
    };
  };

}
