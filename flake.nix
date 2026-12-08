{
  description = "NixOS + home-manager configuration for all my machines";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/master";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    # Unofficial Linux repackaging of Claude Desktop (not in nixpkgs)
    claude-desktop.url = "github:k3d3/claude-desktop-linux-flake";
    claude-desktop.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { nixpkgs, home-manager, claude-desktop, ... }:
    let
      system = "x86_64-linux";

      hosts = [ "laptop" "pc-work" "pc-xabia" ];

      mkHost = hostName:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit claude-desktop; };

          modules = [
            home-manager.nixosModules.home-manager
            ./hosts/${hostName}/configuration.nix
            ./home/home.nix
            ./common/default.nix
          ];
        };
    in {
      nixosConfigurations = nixpkgs.lib.genAttrs hosts mkHost;
    };
}
