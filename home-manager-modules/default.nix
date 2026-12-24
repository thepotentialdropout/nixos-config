{
  pkgs,
  lib,
  ...
}: {
  imports = [
    # ./plasma-manager.nix
    ./virt-manager.nix
    ./git.nix
    ./alacritty.nix
    ./nvf.nix
    ./zsh.nix
    ./aria2.nix
    ./firefox.nix
    ./yazi.nix
    ./tmux.nix
  ];
}
