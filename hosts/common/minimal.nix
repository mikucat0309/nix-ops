{ modulesPath, ... }:
{
  imports = [ "${modulesPath}/profiles/minimal.nix" ];

  boot.bcache.enable = false;
  fonts.fontconfig.enable = false;
  hardware.enableRedistributableFirmware = false;
  nix.channel.enable = false;
  nixpkgs.flake.setNixPath = false;
  nixpkgs.flake.setFlakeRegistry = false;
  services.logrotate.enable = true;
}
