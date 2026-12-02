{
  imports = [
    ./audio.nix
  ];

  services.bootvine.enable = true;
  programs.gtklock.enable = true;
  security.pam.services.gtklock = { };
  programs.dconf.enable = true;

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    settings = {
      publish = {
        disable-publishing = false;
        disable-user-service-publishing = false;
        publish-addresses = true;
        publish-domain = true;
        publish-hinfo = true;
        publish-workstation = true;
      };
    };
  };
}
