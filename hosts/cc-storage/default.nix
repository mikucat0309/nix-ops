{
  imports = [
    ../common/basic.nix
    ../common/openssh.nix
    ../common/user.nix
    ./container.nix
    ./disk.nix
    ./firewall.nix
    ./hardware.nix
    ./network.nix
    ./tailscale.nix
  ];
}
