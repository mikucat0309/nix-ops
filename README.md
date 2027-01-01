# NixOS

## Format & Check

```sh
treefmt --excludes '**/hardware.nix' && nix flake check
```

## cc-router

- OpenFortiVPN
  - hosts/cc-router/root/var/lib/openfortivpn/prod.env
  - hosts/cc-router/root/var/lib/openfortivpn/test.env

```sh
install -m 0600 hosts/cc-router/root/var/lib/openfortivpn/prod.env{.example,}
install -m 0600 hosts/cc-router/root/var/lib/openfortivpn/test.env{.example,}
```

```sh
nix run github:nix-community/nixos-anywhere -- \
  --flake ".#cc-router" \
  --target-host "nixos@0.0.0.0" \
  --extra-files "/hosts/cc-router/root" \
  --generate-hardware-config nixos-generate-config --no-filesystems ./hosts/cc-router/hardware.nix
git add ./hosts/cc-router/hardware.nix
```

## cc-work

```sh
nix run github:nix-community/nixos-anywhere -- \
  --flake ".#cc-work" \
  --target-host "nixos@0.0.0.0" \
  --generate-hardware-config nixos-generate-config --no-filesystems ./hosts/cc-work/hardware.nix
git add ./hosts/cc-work/hardware.nix
```
