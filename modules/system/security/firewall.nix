{ ... }:

{
  # Ensure nftables is used instead of the legacy iptables backend
  networking.nftables.enable = true;

  # Enable firewalld
  services.firewalld.enable = true;
  networking.firewall.allowPing = false;
}
