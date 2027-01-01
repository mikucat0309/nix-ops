{ config, pkgs, ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.systemd.network.wait-online.enable = false;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  time.timeZone = "Asia/Taipei";
  i18n.defaultLocale = "en_US.UTF-8";

  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    hashedPassword = "$y$j9T$qUzqTaY3X9ZRFmGoZXbmL/$tGoVWmxAdKJip35CBfRSYuH0R4SKy5PBdrvALsWojO9";
    openssh.authorizedKeys.keys = [
      "ecdsa-sha2-nistp384 AAAAE2VjZHNhLXNoYTItbmlzdHAzODQAAAAIbmlzdHAzODQAAABhBP+SdNFcqTjNvDijc1j2ZTbuaTDYHPJcBmjTpE5CBeJRU3v/12fprcvUcEMW+nrJmwZsqsE7v/7UPsCKQEX2PuFT1uGv3N5QewEVCfd/Jp7Mg6mAe9u1cPSL2ouUm63jmg== mikucat@laptop"
    ];
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.settings.trusted-users = [ "@wheel" ];

  system.stateVersion = "26.11";
}
