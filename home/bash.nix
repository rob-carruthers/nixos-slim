{ ... }: {
  programs.bash = {
    enable = true;
    shellAliases = {
      tuxedo = "tuxedo /home/rob/todo/todo.txt";
      nupdates = "cat /home/rob/.cache/nix-updates.list";
    };
    initExtra = ''
      nswitch() {
        local refresh=1
        if [[ ''${1:-} == -n ]]; then
          refresh=0
          shift
        fi
        sudo nixos-rebuild switch --flake /home/rob/code/nixos-slim "$@" || return
        (( refresh )) && systemctl --user start --no-block nix-updates-check
        return 0
      }
    '';
  };

  programs.starship.enable = true;

  home.sessionPath = [ "$HOME/.local/bin" ];
}
