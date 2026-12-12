{
  inputs,
  lib,
  ...
}: let
  mkDarwin = hostname:
    inputs.nix-darwin.lib.darwinSystem {
      specialArgs = {
        inherit inputs;
        projectRoot = ./.;
        secrets = ./secrets;
      };
      modules = [./hosts/${hostname}];
    };
in {
  flake.darwinConfigurations = lib.genAttrs ["MacBook"] mkDarwin;
}
