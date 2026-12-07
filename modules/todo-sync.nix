{
  services.syncthing = {
    enable = true;
    user = "rob";
    dataDir = "/home/rob";
    configDir = "/home/rob/.config/syncthing";
    overrideDevices = true;
    overrideFolders = true;
    settings = {
      devices = {
        robcarruthers = {
          id = "5VJGBPN-MSFMJXO-P3TTN7R-DYOXWJ4-FWGRKUJ-LDIUQR2-4H5GEER-O77JPQ7";
        };
        rob-pc = {
          id = "XYX5GU7-C5LE46G-X77V3YM-JBQEUN2-PMDYY6L-NAVLBX4-ZZTQDXT-AQYP2AW";
        };
        rob-laptop = {
          id = "43CHODX-I3HRIMM-JR4QK37-SBMP55S-JNMQB6M-4CZ34G6-7LIYEZP-ENPUNAL";
        };
      };
      folders.todo = {
        path = "/home/rob/todo";
        devices = [
          "robcarruthers"
          "rob-pc"
          "rob-laptop"
        ];
        versioning = {
          type = "simple";
          params.keep = "10";
        };
      };
    };
  };
}
