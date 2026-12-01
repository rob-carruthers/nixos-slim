{ pkgs, ... }:

{
  imports = [
    ./ghostty.nix
    ./labwc.nix
    ./themes.nix
    ./waybar.nix
  ];
  home.packages = with pkgs; [
    pavucontrol
    swayidle
    wl-clipboard
    wlopm
    wofi
  ];
}
