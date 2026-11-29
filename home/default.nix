{ pkgs, host, ... }: {

  home.username = "rob";
  home.homeDirectory = "/home/rob";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      command_timeout = 1000;
      scan_timeout = 100;
      character = {
        error_symbol = "[➜](bold red)";
        success_symbol = "[➜](bold green)";
      };
    };
  };
}
