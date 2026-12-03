{ lib, modulesPath, ... }:

{
  imports = [
    ../../common.nix
    ./security.nix
    (modulesPath + "/profiles/qemu-guest.nix")
  ];

  boot.initrd.availableKernelModules = [
    "ata_piix"
    "uhci_hcd"
    "virtio_pci"
  ];
  boot.initrd.kernelModules = [ "dm-snapshot" ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/mapper/nixos--vg-nixos";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/698A-1A32";
    fsType = "vfat";
    options = [
      "fmask=0022"
      "dmask=0022"
    ];
  };

  swapDevices = [ ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  networking.hostName = "robcarruthers";
  networking.extraHosts = ''
    213.165.84.232 robcarruthers.co.uk robcarruthers.com
  '';

  services.avahi.enable = false;
  programs.dconf.enable = false;

  home-manager.users.rob.imports = [ ./home/rob.nix ];
}
