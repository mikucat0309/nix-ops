{ pkgs, ... }:
{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.settings.trusted-users = [ "user" ];
  nix.gc = {
    automatic = true;
    options = "--delete-older-than 7d";
  };

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  time.timeZone = "Asia/Taipei";
  i18n.defaultLocale = "en_US.UTF-8";

  environment.systemPackages = with pkgs; [
    git
    wget

    neovim
    tmux
    just
    p7zip
    ripgrep
    rclone
    uv
    secretspec
    glab

    podman
    kubectl
    kubelogin-oidc
    k9s

    omp
    herdr
    nono
  ];

  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    hashedPassword = "$y$j9T$asRNNPztlQOUL1y/aHZDq0$4/Y7.VrpOOxADKWVXo8J0fYQjHQaodIkldj6YJLGC3/";
    openssh.authorizedKeys.keys = [
      "ecdsa-sha2-nistp384 AAAAE2VjZHNhLXNoYTItbmlzdHAzODQAAAAIbmlzdHAzODQAAABhBP+SdNFcqTjNvDijc1j2ZTbuaTDYHPJcBmjTpE5CBeJRU3v/12fprcvUcEMW+nrJmwZsqsE7v/7UPsCKQEX2PuFT1uGv3N5QewEVCfd/Jp7Mg6mAe9u1cPSL2ouUm63jmg== mikucat@laptop"
    ];
  };

  system.stateVersion = "26.11";
}
