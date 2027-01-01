{
  networking.firewall = {
    enable = true;
    extraInputRules = ''
      iifname "tailscale0" ip saddr 100.100.0.0/16 tcp dport 2049 accept comment "rclone nfs"
      iifname "tailscale0" ip saddr 100.100.0.0/16 tcp dport 80 accept comment "caddy"
    '';
  };
  networking.nftables.enable = true;
}
