{ modulesPath, ... }:
{
  imports = [ "${modulesPath}/profiles/minimal.nix" ];

  boot.bcache.enable = false;
  fonts.fontconfig.enable = false;
  hardware.enableRedistributableFirmware = false;
  nix.channel.enable = false;
  nix.gc.automatic = true;
  nix.gc.options = "--delete-old";
  nixpkgs.flake.setNixPath = false;
  nixpkgs.flake.setFlakeRegistry = false;
  services.logrotate.enable = true;
  services.lvm.enable = false;
}
