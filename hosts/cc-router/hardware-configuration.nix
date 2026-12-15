{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:
{
  boot.initrd.availableKernelModules = [
    "ata_piix"
    "vmw_pvscsi"
    "sd_mod"
    "sr_mod"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ ];
  boot.extraModulePackages = [ ];
  virtualisation.vmware.guest.enable = true;

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
