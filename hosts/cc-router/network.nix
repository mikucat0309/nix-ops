{
  networking.hostName = "cc-router";
  networking.useNetworkd = true;

  systemd.network = {
    enable = true;
    networks."10-lan" = {
      matchConfig.Name = "en*";
      address = [ "140.113.168.200/25" ];
      gateway = [ "140.113.168.254" ];
      dns = [ "1.1.1.1" ];
    };
    wait-online.timeout = 20;
  };
}
