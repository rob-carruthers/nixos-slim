{
  services.webdav = {
    enable = true;
    user = "rob";
    group = "users";
    environmentFile = "/var/lib/secrets/webdav.env";
    settings = {
      address = "127.0.0.1";
      port = 6065;
      directory = "/home/rob/todo";
      permissions = "CRUD";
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
