{ ... }: {
  programs.bash = {
    enable = true;

    initExtra = ''
      if shopt -q login_shell; then
        [[ -t 0 && $(tty) == /dev/tty1 && -z $DISPLAY && -z $WAYLAND_DISPLAY ]] && exec labwc
      fi
    '';
  };

  programs.starship.enable = true;

  home.sessionPath = [ "$HOME/.local/bin" ];
}
