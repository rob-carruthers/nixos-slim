{
  programs.ghostty = {
    enable = true;
    systemd.enable = true;
    settings = {
      font-family = "JetBrainsMonoNL Nerd Font Mono";
      font-size = 12;

      tab-inherit-working-directory = false;
      window-inherit-working-directory = false;

      window-decoration = "server";
      command = "tmux new-session";

      keybind = [ "ctrl+enter=unbind" ];

      quit-after-last-window-closed = false;

    };
  };
}
