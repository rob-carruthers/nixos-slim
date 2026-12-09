{
  imports = [
    ./audio.nix
    ./avatars.nix
    ./bootvine.nix
    ./check-updates.nix
    ./gdm.nix
  ];

  programs.labwc.enable = true;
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

  services.gvfs.enable = true;
  services.udisks2.enable = true;
  programs.xfconf.enable = true;

  home-manager.users.family = import ../home/family.nix;
}
