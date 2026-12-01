{ pkgs, ... }:

{
  imports = [
    ./ghostty.nix
    ./labwc.nix
    ./themes.nix
    ./waybar.nix
  ];

  programs.firefox.enable = true;

  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    pavucontrol
    swayidle
    wl-clipboard
    wlopm
    wofi
  ];

  fonts.fontconfig.enable = true;
}
