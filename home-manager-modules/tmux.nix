{
  pkgs,
  lib,
  ...
}:
{
  programs.tmux = {
    enable = true;
    plugins = with pkgs.tmuxPlugins; [ ];
    extraConfig = ''
      # resize pane
      

      # vim-like pane switching
      bind -r ^ last-window
      bind -r k select-pane -U
      bind -r j select-pane -D
      bind -r h select-pane -L
      bind -r l select-pane -R
    '';

  };
   
  home.packages = with pkgs; [
    tmux-sessionizer
  ];
}
