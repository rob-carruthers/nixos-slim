{ ... }: {
  programs.bash = {
    enable = true;
    shellAliases = {
      nswitch = "sudo nixos-rebuild switch --flake /home/rob/code/nixos-slim";
    };
  };

  programs.starship.enable = true;

  home.sessionPath = [ "$HOME/.local/bin" ];
}
