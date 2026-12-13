{ config, lib, ... }:

{
  boot.initrd.availableKernelModules = [
    "nvme"
    "xhci_pci"
    "ahci"
    "usb_storage"
    "usbhid"
    "sd_mod"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];
  boot.kernelParams = [
    "memmap=0x10000$0x0002ec1437d0"
    "memmap=0x100000$0x002ee143950"
  ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/88ed434a-a692-447f-9caf-5814016a3305";
    fsType = "btrfs";
    options = [ "subvol=@nixos" ];
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/A4D8-44F7";
    fsType = "vfat";
    options = [
      "fmask=0055"
      "dmask=0055"
    ];
  };

  swapDevices = [
    { device = "/dev/disk/by-uuid/cf359ae3-d3a3-4e3d-bc17-9e1b042c352a"; }
  ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

  services.udev.extraRules = ''
    ACTION=="change", SUBSYSTEM=="power_supply", KERNEL=="apple_mfi_fastcharge*", ATTR{charge_type}="Fast"
  '';

  fileSystems."/mnt/data.disk" = {
    device = "/dev/disk/by-uuid/E4888080888052CA";
    fsType = "ntfs3";
    options = [
      "defaults"
      "noatime"
      "ro"
    ];
  };

  hardware.graphics.enable = true;
  hardware.nvidia.open = true;
  services.xserver.videoDrivers = [ "nvidia" ];

  # Enable wake-on-lan for ethernet
  networking.networkmanager.ensureProfiles.profiles.wired = {
    connection = {
      id = "wired";
      type = "ethernet";
      interface-name = "enp6s0";
    };
    ethernet.wake-on-lan = "64"; # 64 = magic
    ipv4.method = "auto";
    ipv6.method = "auto";
  };
}
