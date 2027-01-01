{
  lib,
  pkgs,
  ...
}:
let
  vpns = {
    test = {
      ifname = "ppp-test";
      realm = "test";
      routes = [
        "10.2.0.0/16"
        "10.4.1.0/24"
        "10.4.2.0/24"
      ];
    };
    prod = {
      ifname = "ppp-prod";
      realm = "prod";
      routes = [ "10.1.0.0/16" ];
    };
  };
in
{
  systemd.services = lib.mapAttrs' (
    name: vpn:
    lib.nameValuePair "openfortivpn-${name}" {
      description = "Fortinet VPN (${name})";
      wantedBy = [ "multi-user.target" ];
      wants = [ "network-online.target" ];
      after = [ "network-online.target" ];

      script = ''
        . /var/lib/openfortivpn/${name}.env
        cat > "$RUNTIME_DIRECTORY/config" <<EOF
        pppd-ifname = ${vpn.ifname}
        host = $host
        port = $port
        trusted-cert = d9921fc2c7702e215826ea75b17511f3d59b7d5ed328b92e29b79307e90c84f9
        realm = ${vpn.realm}
        username = $username
        password = $password
        set-routes = 0
        set-dns = 0
        EOF
        exec ${lib.getExe pkgs.openfortivpn} -c "$RUNTIME_DIRECTORY/config"
      '';

      postStart = lib.concatMapStrings (route: ''
        ${pkgs.iproute2}/bin/ip route replace ${route} dev ${vpn.ifname}
      '') vpn.routes;

      serviceConfig = {
        Type = "notify";
        Restart = "on-failure";
        RestartSec = "30s";
        RuntimeDirectory = "openfortivpn-${name}";
        RuntimeDirectoryMode = "0700";
        UMask = "0077";
        PrivateTmp = true;
      };
    }
  ) vpns;
}
