{lib, ...}: {
  perSystem = {
    pkgs,
    system,
    ...
  }: let
    mkNixosTest = test:
      pkgs.testers.runNixOSTest (import test);
  in
    lib.optionalAttrs (lib.hasSuffix "-linux" system) {
      checks.generate-age-identity = mkNixosTest ./tests/generate-age-identity.nix;
    };
}
