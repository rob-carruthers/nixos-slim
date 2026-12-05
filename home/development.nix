{ pkgs, ... }:

{
  home.packages = [
    pkgs.git
    pkgs.nil
    pkgs.nixfmt
    pkgs.uv
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
