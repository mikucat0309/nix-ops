{ lib, pkgs, ... }:
{
  networking.firewall.trustedInterfaces = [ "tailscale0" ];

  services.tailscale = {
    enable = true;
    openFirewall = true;
    useRoutingFeatures = "server";
    relayServerPort = 46410;
    disableUpstreamLogging = true;
    extraSetFlags = [
      "--advertise-exit-node"
      "--advertise-routes=10.39.1.0/24"
    ];
  };

  services.networkd-dispatcher = {
    enable = true;
    rules."50-tailscale-optimizations" = {
      onState = [ "routable" ];
      script = ''
        case "$IFACE" in
          en*) ${lib.getExe pkgs.ethtool} -K "$IFACE" rx-udp-gro-forwarding on rx-gro-list off ;;
        esac
      '';
    };
  };
}
