{
  name = "generate-age-identity";

  nodes.machine = {pkgs, ...}: {
    imports = [
      ../modules/nixos/common/services/generate-age-identity.nix
    ];

    environment.systemPackages = [pkgs.age];
    services.generate-age-identity.enable = true;
  };

  testScript = ''
    machine.wait_for_unit("generate-age-identity.service")

    private_key = "/etc/secrets/age-identity"
    public_key = "/etc/secrets/age-identity.pub"
    machine.succeed(f"test -f {private_key}")
    machine.succeed(f"test -f {public_key}")
    machine.succeed(f'test "$(stat -c "%a %U %G" {private_key})" = "400 root root"')
    machine.succeed(f'test "$(stat -c "%a %U %G" {public_key})" = "444 root root"')

    derived_public_key = machine.succeed(f"age-keygen -y {private_key}").strip()
    written_public_key = machine.succeed(f"cat {public_key}").strip()
    assert written_public_key == derived_public_key
    journal_public_key = machine.succeed(
        "journalctl -u generate-age-identity.service -o cat --no-pager "
        "| grep 'age public key: ' | tail -n 1"
    ).strip()
    assert journal_public_key == f"age public key: {derived_public_key}"

    key_before_restart = machine.succeed(f"sha256sum {private_key}").strip()
    machine.succeed("systemctl restart generate-age-identity.service")
    key_after_restart = machine.succeed(f"sha256sum {private_key}").strip()
    assert key_before_restart == key_after_restart
  '';
}
