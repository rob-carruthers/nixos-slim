{
  home.username = "rob";
  home.homeDirectory = "/home/rob";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  imports = [
    ./bash.nix
    ./ghostty.nix
    ./helix.nix
    ./labwc.nix
    ./lazygit.nix
    ./starship.nix
    ./tmux.nix
    ./waybar.nix
  ];
}
