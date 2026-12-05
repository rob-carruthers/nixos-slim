{
  services.displayManager = {
    gdm.enable = true;
    defaultSession = "labwc";
    autoLogin = {
      enable = true;
      user = "rob";
    };
  };
}
