{ lib, ... }:

{
  services.displayManager = {
    gdm.enable = true;
    defaultSession = "labwc";
    autoLogin = {
      enable = true;
      user = "rob";
    };
  };

  programs.dconf.profiles.gdm.databases = [
    {
      settings."org/gnome/desktop/session".idle-delay = lib.gvariant.mkUint32 300;
    }
  ];
}
