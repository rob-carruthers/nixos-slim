{
  home.username = "family";
  home.homeDirectory = "/home/family";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  imports = [
    ./bash.nix
    ./labwc.nix
    ./swayidle.nix
    ./themes.nix
  ];
}
