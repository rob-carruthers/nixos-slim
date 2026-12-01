{ pkgs, ... }:

{
  imports = [
    ./audio.nix
  ];
  programs.firefox.enable = true;
  programs.gtklock.enable = true;
  security.pam.services.gtklock = { };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
}
