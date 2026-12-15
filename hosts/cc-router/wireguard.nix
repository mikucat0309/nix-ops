{ config, ... }:
let
  port = 51820;
in
{
  networking.firewall = {
    trustedInterfaces = [ "wg0" ];
    allowedUDPPorts = [ port ];
  };

  systemd.network = {
    networks."50-wg0" = {
      matchConfig.Name = "wg0";
      linkConfig.RequiredForOnline = "no";
      address = [ "10.39.39.1/24" ];
      routes = [
        {
          Destination = "10.39.1.0/24";
          Gateway = "10.39.39.2";
        }
      ];
    };
    netdevs."50-wg0" = {
      netdevConfig = {
        Kind = "wireguard";
        Name = "wg0";
      };

      wireguardConfig = {
        ListenPort = port;
        PrivateKeyFile = config.age.secrets.wg0-key.path;
      };
      wireguardPeers = [
        {
          # home router
          PublicKey = "Iswn4q03rpEcjJrogMaP6Lzwb5P4XPvROkWRchRFICc=";
          AllowedIPs = [
            "10.39.39.2/32"
            "10.39.1.0/24"
          ];
        }
      ];
    };
  };
}
