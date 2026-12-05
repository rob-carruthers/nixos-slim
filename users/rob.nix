{
  users.users.rob = {
    isNormalUser = true;
    description = "Rob Carruthers";
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBQEEdPQ/wUhiEJRRPnMRsMEoBHXLM2p1CLRsYVXnZFC"
    ];
  };
}
