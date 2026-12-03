{ pkgs, ... }:

{
  imports = [
    ./ghostty.nix
    ./labwc.nix
    ./themes.nix
    ./waybar.nix
  ];

  programs.firefox.enable = true;
  programs.bash.initExtra = ''
    if shopt -q login_shell; then
      [[ -t 0 && $(tty) == /dev/tty1 && -z $DISPLAY && -z $WAYLAND_DISPLAY ]] && exec labwc
    fi
  '';

  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
    pavucontrol
    swayidle
    wl-clipboard
    wlopm
    wofi
  ];

  fonts.fontconfig.enable = true;
}
