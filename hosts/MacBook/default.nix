{inputs, ...}: {
  imports = [
    inputs.home-manager.darwinModules.home-manager
  ];

  nixpkgs.hostPlatform = "aarch64-darwin";

  system.stateVersion = 7;
  system.primaryUser = "fanghr";
  users.users.fanghr.home = "/Users/fanghr";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {inherit inputs;};
    users.fanghr = import ../../modules/home-manager/fanghr/darwin.nix;
  };
}
