{
  description = "Basic Flake importing configuration.nix";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    ts-new.url = "github:nixos/nixpkgs/4a29d733e8a7d5b824c3d8c958a946a98";
  };

  outputs = { self, nixpkgs, ts-new, ... }:
    let
      system = "x86_64-linux";
      
      pkgsNew = import ts-new {
        inherit system;
        config = { allowUnfree = true; };
      };

      tsNewOverlay = final: prev: {
        teamspeak6-client = pkgsNew.teamspeak6-client;
      };
    in
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./configuration.nix
          {
            nixpkgs.overlays = [ tsNewOverlay ];
          }
        ];
      };
    };
}
