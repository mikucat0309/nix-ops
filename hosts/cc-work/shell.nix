{ pkgs, ... }:
{
  users.defaultUserShell = pkgs.fish;

  environment.variables = {
    EDITOR = "nvim";
    PYTHON_HISTORY = "/dev/null";
    UV_NO_MANAGED_PYTHON = "1";
  };

  environment.shellAliases = {
    update = "sudo nixos-rebuild switch --flake github:mikucat0309/nix-ops";
    gs = "git status";
    ga = "git add";
    gc = "git commit";
    gca = "git commit --amend --reset-author";
    gp = "git push";
    gpf = "git push --force-with-lease";
    gl = "git log";
    glo = "git log --oneline";
    gsw = "git switch";
    gb = "git branch";
    y = "yazi";
    k = "kubectl";
  };

  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      fish_vi_key_bindings
      set fish_greeting
    '';
  };
}
