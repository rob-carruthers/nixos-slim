{ modulesPath, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../common.nix
    ./security.nix
    ./webdav.nix
    ../../modules/todo-sync.nix
    (modulesPath + "/profiles/qemu-guest.nix")
  ];

  networking.hostName = "robcarruthers";
  networking.extraHosts = ''
    213.165.84.232 robcarruthers.co.uk robcarruthers.com
  '';

  services.avahi.enable = false;
  programs.dconf.enable = false;

  home-manager.users.rob.imports = [ ./home/rob.nix ];
}
