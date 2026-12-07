{
  services.webdav = {
    enable = true;
    user = "rob";
    group = "users";
    environmentFile = "/var/lib/secrets/webdav.env";
    settings = {
      address = "127.0.0.1";
      port = 6065;
      scope = "/home/rob/todo";
      modify = true;
      auth = true;
      users = [
        {
          username = "rob";
          password = "{env}WEBDAV_PASSWORD";
        }
      ];
    };
  };

  services.caddy = {
    enable = true;
    virtualHosts."tasks.robcarruthers.co.uk".extraConfig = ''
      reverse_proxy 127.0.0.1:6065
    '';
  };
}
