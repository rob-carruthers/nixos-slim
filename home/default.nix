{ pkgs, host, ... }: {

  home.username = "rob";
  home.homeDirectory = "/home/rob";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  imports = [
    ./ghostty.nix
    ./labwc.nix
    ./starship.nix
    ./waybar.nix
  ];
}
