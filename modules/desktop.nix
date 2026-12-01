{
  imports = [
    ./audio.nix
  ];
  programs.gtklock.enable = true;
  security.pam.services.gtklock = { };
}
