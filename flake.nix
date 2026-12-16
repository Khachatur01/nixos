{
  description = "NixOS configurations";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    freecad-mcp = {
      url = "github:neka-nat/freecad-mcp";
      flake = false;
    };
    # Only for llama.cpp, which needs recent releases for new models; see
    # modules/nixos/llama-cpp.nix.
    nixpkgs-llama.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    # Local checkout; keeps its own pinned nixpkgs and Rust toolchain.
    mnemosyne.url = "git+file:///run/media/ssd2/self/projects/ephen/memory";
  };

  outputs =
    { self, nixpkgs, ... }@inputs:
    let
      # Build a NixOS system from hosts/<hostname>, with the shared modules applied.
      mkHost =
        {
          hostname,
          system ? "x86_64-linux",
          username ? "nixos",
        }:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs hostname username; };
          modules = [
            ./modules/nixos
            ./hosts/${hostname}
          ];
        };
    in
    {
      nixosConfigurations = {
        rogstrix = mkHost { hostname = "rogstrix"; };
      };

      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-rfc-style;
    };
}
