{
  networking = {
    hostName = "cc-storage";
    useNetworkd = true;
  };

  systemd.network = {
    enable = true;
    wait-online.timeout = 20;
    networks."10-lan" = {
      matchConfig.Name = "en*";
      DHCP = "ipv4";
      dns = [ "1.1.1.1" ];
    };
  };
}
