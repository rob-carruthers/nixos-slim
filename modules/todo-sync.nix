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
          id = "AAAA-...";
        };
        rob-pc = {
          id = "XYX5GU7-C5LE46G-X77V3YM-JBQEUN2-PMDYY6L-NAVLBX4-ZZTQDXT-AQYP2AW";
        };
        rob-laptop = {
          id = "CCCC-...";
        };
      };
      folders.todo = {
        path = "/home/rob/todo";
        devices = [
          "robcarruthers"
          "rob-pc"
          "rob-laptop"
        ];
      };
    };
  };
}
