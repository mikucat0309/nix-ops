{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    inputs@{
      self,
      nixpkgs,
      disko,
      ...
    }:
    let
      mkHost =
        hostname:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            disko.nixosModules.disko
            ./hosts/${hostname}
          ];
        };
    in
    {
      nixosConfigurations = {
        cc-router = mkHost "cc-router";
        cc-storage = mkHost "cc-storage";
        cc-work = mkHost "cc-work";
      };
    };
}
