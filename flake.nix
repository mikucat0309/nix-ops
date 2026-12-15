{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    secrets = {
      url = "git+ssh://git@github.com/mikucat0309/nix-ops-private.git";
      flake = false;
    };
  };
  outputs =
    inputs@{
      nixpkgs,
      disko,
      agenix,
      ...
    }:
    let
      mkHost =
        hostname:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            disko.nixosModules.disko
            agenix.nixosModules.default
            ./hosts/${hostname}
            { networking.hostName = hostname; }
          ];
        };
    in
    {
      nixosConfigurations = {
        cc-router = mkHost "cc-router";
      };
    };
}
