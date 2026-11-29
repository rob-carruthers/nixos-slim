{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    bootvine = {
      url = "git+https://codeberg.org/wvhulle/bootvine";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      bootvine,
      ...
    }:
    {
      nixosConfigurations = nixpkgs.lib.genAttrs [ "rob-pc" "rob-laptop" ] (
        host:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit host; };
          modules = [
            bootvine.nixosModules.default
            home-manager.nixosModules.home-manager
            ./hosts/${host}/default.nix
            ./common.nix
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "hm-bak";
                users.rob = import ./home;
              };
            }
          ];
        }
      );
    };
}
