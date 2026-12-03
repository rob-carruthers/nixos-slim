{ pkgs, ... }:

{
  services.bootvine.enable = true;
  services.bootvine.kmscon.enable = true;
  fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
  services.kmscon.config.font-name = "JetBrainsMono Nerd Font Mono";
  services.kmscon.config.font-size = 20;
}
