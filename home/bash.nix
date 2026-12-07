{ ... }: {
  programs.bash = {
    enable = true;
    shellAliases = {
      nswitch = "sudo nixos-rebuild switch --flake /home/rob/code/nixos-slim";
      tuxedo = "tuxedo /home/rob/todo/todo.txt";
    };
  };

  programs.starship.enable = true;

  home.sessionPath = [ "$HOME/.local/bin" ];
}
