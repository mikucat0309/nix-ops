{
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix
    ./disk.nix
    ./secrets.nix
    ./openfortivpn.nix
    ./openssh.nix
    ./wireguard.nix
    ./tailscale.nix
  ];
}
