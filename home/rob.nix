{ pkgs, ... }:

{
  home.username = "rob";
  home.homeDirectory = "/home/rob";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  imports = [
    ./bash.nix
    ./helix.nix
    ./htop.nix
    ./lazygit.nix
    ./starship.nix
    ./tmux.nix
  ];

  home.packages = [ pkgs.tuxedo ];
}
