{ pkgs, ... }:
{
  networking.networkmanager.enable = false;
  networking.useNetworkd = true;
  services.resolved.enable = true;
  systemd.network = {
    enable = true;
    networks = {
      "99-wireless-client-dhcp" = {
        matchConfig.Name = "wlan0";
        networkConfig = {
          DHCP = "yes";
          KeepConfiguration = true;
        };
      };
    };
  };

  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  networking.wireless.iwd.enable = true;
  networking.wireless.iwd.settings = {
    Network = {
      EnableIPv6 = true;
      RoutePriorityOffset = 300;
    };
    Settings = {
      AutoConnect = true;
      AddressRandomization = "network"; # Randomise MAC address per-network
      IPv6PrivacyExtensions = "yes";
    };
  };

  environment.systemPackages = with pkgs; [
    wireless-regdb
  ];
}
