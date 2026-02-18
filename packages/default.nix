{ pkgs, inputs, ... }:
{
  main = pkgs.callPackage ./main.nix { inherit inputs; };
}
