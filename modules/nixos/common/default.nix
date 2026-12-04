{
  inputs,
  lib,
  ...
}: {
  imports = [
    ./container
    ./desktop
    ./hardware
    ./nix
    ./services
    ./users
    ./agenix.nix
    ./constants.nix
    ./gaming.nix
    ./kernel.nix
    ./misc.nix
    ./networking.nix
    ./podman.nix
    ./security.nix
    ./upgrade-diff.nix
    ../../shared
    inputs.home-manager.nixosModules.home-manager
    inputs.nix-index-database.nixosModules.default
    inputs.noctalia.nixosModules.default
  ];

  home-manager.extraSpecialArgs = {inherit inputs;};

  boot.zfs.forceImportRoot = lib.mkDefault false;

  system.stateVersion = "24.05";
}
