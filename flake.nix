{
  description = "ryanmalonzo's nix-darwin dotfiles";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.11";
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      nix-darwin,
      ...
    }@inputs:
    let
      # The attribute name is the machine's hostname, which is what
      # darwin-rebuild looks up when no configuration is named.
      mkHost =
        hostname:
        {
          username,
          modules ? [ ],
        }:
        nix-darwin.lib.darwinSystem {
          system = "aarch64-darwin";
          specialArgs = { inherit inputs self username; };
          modules = [
            ./modules/darwin
            { networking.hostName = hostname; }
          ]
          ++ modules;
        };
    in
    {
      formatter.aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixfmt-tree;

      darwinConfigurations = nixpkgs.lib.mapAttrs mkHost {
        Ryans-MacBook-Pro = {
          username = "ryanmalonzo";
          modules = [ ./hosts/Ryans-MacBook-Pro.nix ];
        };
        D46HNH3H22 = {
          username = "ryan.malonzo";
          modules = [ ./hosts/D46HNH3H22.nix ];
        };
      };
    };
}
