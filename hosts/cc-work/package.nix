{ pkgs, ... }: {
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
}
