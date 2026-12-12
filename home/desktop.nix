{ pkgs, ... }:

{
  imports = [
    ./desktop-icons.nix
    ./dicons.nix
    ./ghostty.nix
    ./labwc.nix
    ./swayidle.nix
    ./themes.nix
    ./waybar.nix
  ];

  programs.firefox.enable = true;
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
    papirus-icon-theme
    pavucontrol
    wl-clipboard
    wlopm
    wofi
    thunar
    thunar-volman
    xfdesktop
  ];

  fonts.fontconfig.enable = true;
}
