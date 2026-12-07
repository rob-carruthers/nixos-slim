{ modulesPath, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../common.nix
    ../../users/family.nix
    ../../modules/battery-conservative.nix
    ../../modules/bluetooth.nix
    ../../modules/desktop.nix
    ../../modules/development.nix
    ../../modules/legion-kb-off.nix
    ../../modules/printing.nix
    ../../modules/todo-sync.nix
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  networking.hostName = "rob-laptop";

  console = {
    keyMap = "uk";
  };

  # Configure keymap in X11
  services.xserver.xkb.layout = "gb";

  services.libinput.enable = true;
  services.joycond.enable = true;

  environment.systemPackages = with pkgs; [
    acpi
    pcsx2
    evtest
  ];

  home-manager.users.rob.imports = [ ./home/rob.nix ];
  home-manager.users.family.imports = [ ./home/labwc.nix ];

}
