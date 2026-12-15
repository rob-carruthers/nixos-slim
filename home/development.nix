{ pkgs, ... }:

{
  home.packages = [
    pkgs.git
    pkgs.uv
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
