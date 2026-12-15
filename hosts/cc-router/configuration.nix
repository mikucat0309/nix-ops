{ config, pkgs, ... }:
{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.settings.trusted-users = [ "user" ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.systemd.network.wait-online.enable = false;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.useNetworkd = true;
  networking.nftables.enable = true;
  networking.firewall = {
    enable = true;
    extraInputRules = ''
      ip saddr 140.113.0.0/16 accept
    '';
  };

  systemd.network = {
    enable = true;
    wait-online.timeout = 20;
    networks."10-lan" = {
      matchConfig.Name = "en*";
      address = [ "140.113.168.200/25" ];
      gateway = [ "140.113.168.254" ];
      dns = [ "1.1.1.1" ];
    };
  };

  time.timeZone = "Asia/Taipei";
  i18n.defaultLocale = "en_US.UTF-8";

  environment.systemPackages = with pkgs; [
    git
    vim
    wget
    tmux
    ethtool
  ];

  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    hashedPasswordFile = config.age.secrets.user-password.path;
    openssh.authorizedKeys.keys = [
      "ecdsa-sha2-nistp384 AAAAE2VjZHNhLXNoYTItbmlzdHAzODQAAAAIbmlzdHAzODQAAABhBP+SdNFcqTjNvDijc1j2ZTbuaTDYHPJcBmjTpE5CBeJRU3v/12fprcvUcEMW+nrJmwZsqsE7v/7UPsCKQEX2PuFT1uGv3N5QewEVCfd/Jp7Mg6mAe9u1cPSL2ouUm63jmg== mikucat@laptop"
    ];
  };

  system.stateVersion = "26.11";
}
