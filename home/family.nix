{ pkgs, ... }:

{
  home.username = "family";
  home.homeDirectory = "/home/family";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  imports = [
    ./bash.nix
    ./desktop-icons.nix
    ./dicons.nix
    ./labwc.nix
    ./swayidle.nix
    ./themes.nix
  ];

  home.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    pavucontrol
    wl-clipboard
    wlopm
    thunar
    thunar-volman
  ];

  fonts.fontconfig.enable = true;
}
