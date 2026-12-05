{
  description = "Shared macOS (nix-darwin + Home Manager) configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nix-darwin,
      home-manager,
    }:
    let
      mkDarwinHost = import ./lib/mkDarwinHost.nix {
        inherit inputs nix-darwin home-manager nixpkgs;
      };
    in
    {
      # Build or switch on the current host:
      #   darwin-rebuild build --flake ~/src/nix
      #   sudo darwin-rebuild switch --flake ~/src/nix
      # Or target a specific host explicitly:
      #   sudo darwin-rebuild switch --flake ~/src/nix#freya
      darwinConfigurations = {
        freya = mkDarwinHost {
          hostname = "freya";
          username = "svenknobloch";
          system = "aarch64-darwin";
        };
      };
    };
}
