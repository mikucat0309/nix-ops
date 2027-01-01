{
  # internet <- ts: SNAT
  # internet -> ts: DROP
  # internet <-> wg: DROP
  # internet <-> ppp: DROP
  # ts <-> wg: ACCEPT
  # ts -> ppp: SNAT
  # ts <- ppp: DROP
  # wg -> ppp: SNAT
  # wg <- ppp: DROP
  networking.firewall = {
    enable = true;
    trustedInterfaces = [ "wg0" ];
    allowedUDPPorts = [
      46410
      51820
    ];
    extraInputRules = ''
      ip saddr 140.113.0.0/16 accept
    '';
    filterForward = true;
    extraForwardRules = ''
      iifname "tailscale0" oifname "en*" accept comment "exit node"
      iifname "tailscale0" oifname "wg0" accept
      iifname "wg0" oifname "tailscale0" accept
      iifname { "tailscale0", "wg0" } oifname "ppp-*" accept
    '';
  };

  networking.nftables = {
    enable = true;
    tables.forward-nat = {
      family = "inet";
      content = ''
        chain postrouting {
          type nat hook postrouting priority srcnat; policy accept;
          iifname "tailscale0" oifname "en*" masquerade comment "exit node"
          iifname { "tailscale0", "wg0" } oifname "ppp-*" masquerade
        }
      '';
    };
  };
}
