{
  description = "Basic Flake importing configuration.nix";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixpkgs-teamspeak.url = "github:NixOS/nixpkgs/release-26.11";
  };

  outputs = { self, nixpkgs, nixpkgs-teamspeak, ... }:
    let
      system = "x86_64-linux";
      teamspeakPkgs = import nixpkgs-teamspeak.outPath {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./configuration.nix
          ({ ... }: {
            nixpkgs.overlays = [
              (final: prev: {
                teamspeak6-client = teamspeakPkgs.teamspeak6-client;
              })
            ];
          })
        ];
      };
    };
}

