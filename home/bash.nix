{ ... }: {
  programs.bash.enable = true;

  programs.starship.enable = true;

  home.sessionPath = [ "$HOME/.local/bin" ];
}
