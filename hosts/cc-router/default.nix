{
  imports = [
    ../common/basic.nix
    ../common/openssh.nix
    ../common/minimal.nix
    ../common/user.nix
    ./disk.nix
    ./firewall.nix
    ./hardware.nix
    ./network.nix
    ./openfortivpn.nix
    ./tailscale.nix
    ./wireguard.nix
  ];
}
