nix := (
  'podman run --rm -it' +
  ' -e NIX_CONFIG="experimental-features = nix-command flakes"' +
  ' -v nix-store:/nix' +
  ' -v nix-cache:/root/.cache/nix' +
  ' -v "$HOME/.ssh:/root/.ssh:ro"' +
  ' -v "$(pwd):/work" -w /work' +
  ' docker.io/nixos/nix:2.36.1'
)

default:
  @just --list

shell:
  {{ nix }}

deploy host:
  {{ nix }} nix run nixpkgs#nixos-rebuild \
    -- switch --flake .#{{ host }} --target-host user@{{ host }} \
    --elevate=sudo --ask-elevate-password

update:
  {{ nix }} nix flake update
