# NixOS

## Format & Check

```sh
treefmt --excludes '**/hardware.nix' && nix flake check
```

## Install

```sh
target=cc-router
nix run github:nix-community/nixos-anywhere -- \
  --flake ".#$target" \
  --target-host "nixos@0.0.0.0" \
  --extra-files "/hosts/$target/root" \
  --generate-hardware-config nixos-generate-config --no-filesystems ./hosts/$target/hardware.nix
git add ./hosts/$target/hardware.nix
```

## cc-router

VPN router

### Setup

- OpenFortiVPN
  - hosts/cc-router/root/var/lib/openfortivpn/prod.env
  - hosts/cc-router/root/var/lib/openfortivpn/test.env

```sh
install -m 0600 hosts/cc-router/root/var/lib/openfortivpn/prod.env{.example,}
install -m 0600 hosts/cc-router/root/var/lib/openfortivpn/test.env{.example,}
```

## cc-storage

Object storage server

### Setup

- RustFS
  - hosts/cc-storage/root/var/lib/rustfs/.env
- rclone
  - hosts/cc-storage/root/var/lib/rclone/.env

```sh
install -m 0600 hosts/cc-storage/root/var/lib/rustfs/.env{.example,}
install -m 0600 hosts/cc-storage/root/var/lib/rclone/.env{.example,}
```

## cc-work

Workstation
