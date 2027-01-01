{
  # generatePrivateKeyFile is not supported by the networkd backend
  networking.wireguard.useNetworkd = false;
  networking.wireguard.interfaces.wg0 = {
    ips = [ "10.39.39.1/24" ];
    listenPort = 51820;
    privateKeyFile = "/var/lib/wireguard/wg0.key";
    generatePrivateKeyFile = true;
    peers = [
      {
        name = "home-router";
        publicKey = "Iswn4q03rpEcjJrogMaP6Lzwb5P4XPvROkWRchRFICc=";
        allowedIPs = [
          "10.39.39.2/32"
          "10.39.1.0/24"
        ];
      }
    ];
  };
}
