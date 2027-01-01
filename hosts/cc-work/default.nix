{
  imports = [
    ../common/basic.nix
    ../common/openssh.nix
    ../common/user.nix
    ./disk.nix
    ./firewall.nix
    ./hardware.nix
    ./network.nix
    ./package.nix
    ./shell.nix
    ./tailscale.nix
    ./yazi.nix
  ];
}
