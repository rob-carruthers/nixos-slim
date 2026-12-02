{ pkgs, ... }:

{
  home.packages = [
    pkgs.git
    pkgs.nil
    pkgs.nixfmt
    pkgs.uv
  ];
}
