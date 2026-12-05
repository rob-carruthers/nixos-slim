{ pkgs, modulesPath, ... }:

{
  imports = [
    ./users/rob.nix
    ./modules/security.nix
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  nixpkgs.config.allowUnfree = true;
  nixpkgs.overlays = [ (import ./overlays/memphis98.nix) ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  boot = {
    loader.systemd-boot = {
      enable = true;
      configurationLimit = 10;
    };

    consoleLogLevel = 0;
    kernelParams = [
      "quiet"
      "udev.log_level=3"
      "systemd.show_status=auto"
    ];

    loader.efi.canTouchEfiVariables = true;
  };

  networking.networkmanager.enable = true;
  systemd.services.NetworkManager-wait-online.enable = false;

  time.timeZone = "Europe/London";
  i18n.defaultLocale = "en_GB.UTF-8";

  environment.etc.inputrc.text = ''
    $include ${pkgs.bashInteractive}/etc/inputrc
    "\e[5~": history-search-backward
    "\e[6~": history-search-forward
  '';

  services.openssh.enable = true;
  services.getty.autologinOnce = true;
  services.getty.autologinUser = "rob";

  environment.systemPackages = with pkgs; [
    helix
    htop
    lm_sensors
    ripgrep
    starship
  ];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  system.stateVersion = "26.05"; # Did you read the comment?
}
