{lib, ...}: {
  perSystem = {
    self',
    inputs',
    pkgs,
    ...
  }: {
    devShells.default = self'.devShells.pre-commit.overrideAttrs (
      _: prev: let
        commonPackages = [
          inputs'.agenix.packages.default
          inputs'.disko.packages.default
          inputs'.nixos-anywhere.packages.default
          inputs'.deploy-rs.packages.default
          inputs'.qbittorrent-password.packages.default
          pkgs.nurl
          pkgs.openssl
          pkgs.nix-tree
          pkgs.omnix
          inputs'.nix-minecraft.packages.nix-modrinth-prefetch
        ];
        linuxPackages = [
          pkgs.nixos-facter
          (pkgs.writeScriptBin "mk-oidc-client-id" ''
            ${lib.getExe pkgs.authelia} crypto rand --length 72 --charset rfc3986
          '')
          (pkgs.writeScriptBin "mk-oidc-client-secret" ''
            ${lib.getExe pkgs.authelia} crypto hash generate pbkdf2 --variant sha512 --random --random.length 72 --random.charset rfc3986
          '')
          (pkgs.writeScriptBin "mk-rsa-keypair" ''
            ${lib.getExe pkgs.authelia} crypto pair rsa generate
          '')
        ];
      in {
        buildInputs =
          (prev.buildInputs or [])
          ++ commonPackages
          ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux linuxPackages;
      }
    );
  };
}
