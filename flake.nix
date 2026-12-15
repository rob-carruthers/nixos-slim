{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    dicons = {
      url = "github:maydayv7/dicons";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helix-config = {
      url = "github:rob-carruthers/helix";
      flake = false;
    };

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
    inputs@{
      nixpkgs,
      dicons,
      helix-config,
      home-manager,
      bootvine,
      ...
    }:
    {
      nixosConfigurations = nixpkgs.lib.genAttrs [ "rob-pc" "rob-laptop" "robcarruthers" ] (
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
                extraSpecialArgs = { inherit inputs host; };
                sharedModules = [ inputs.dicons.homeManagerModules.default ];
                users.root = import ./home/root.nix;
                users.rob = import ./home/rob.nix;
              };
            }
          ];
        }
      );

      devShells.x86_64-linux.default =
        let
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
        in
        pkgs.mkShell {
          packages = with pkgs; [
            nil
            nixfmt
          ];
        };
    };
}
