{ modulesPath, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./monitors.nix
    ../../common.nix
    ../../users/family.nix
    ../../modules/desktop.nix
    ../../modules/development.nix
    ../../modules/printing.nix
    ../../modules/plex.nix
    ../../modules/todo-sync.nix
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  networking.hostName = "rob-pc";

  console = {
    keyMap = "us";
  };

  # Configure keymap in X11
  services.xserver.xkb.layout = "us";

  # services.libinput.enable = true;
  users.users.rob = {
    extraGroups = [ "dialout" ];
  };

  home-manager.users.rob.imports = [ ./home/rob.nix ];
  home-manager.users.family.imports = [
    ./home/kanshi.nix
    ./home/labwc.nix
  ];
  # Enable local access to MPD
  networking.firewall.allowedTCPPorts = [ 6600 ];
}
