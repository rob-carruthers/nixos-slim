{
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
      hostname = {
        ssh_only = false;
      };
      username = {
        show_always = true;
      };
    };
  };
}
