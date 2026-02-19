{
  description = "Basic Python template with UV";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    flake-parts.url = "github:hercules-ci/flake-parts";

    treefmt-nix.url = "github:numtide/treefmt-nix";
    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";

    git-hooks.url = "github:cachix/git-hooks.nix";
    git-hooks.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      flake-parts,
      self,
      ...
    }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } (_: {
      systems = [
        "x86_64-linux"
        # "aarch64-linux"
        # "aarch64-darwin"
      ];

      flake.nixosModules = import ./modules self;

      imports = [
        ./shell.nix
      ];

      perSystem =
        { pkgs, ... }:
        {
          formatter = pkgs.alejandra;

          packages = import ./packages { inherit pkgs inputs; };
        };
    });
}
