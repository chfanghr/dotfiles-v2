# Post-quantum agenix migration

All tracked `.age` secrets listed below have been rekeyed to the local mock
post-quantum key in `secrets/mock-host-key.pub`. The matching private identity is
kept outside this repository at
`/home/fanghr/Developer/agenix-keys/post-quantum`.

**This is a build-only mock configuration.** Every secret currently has the same
mock recipient, which is not installed on any host. Do not deploy these
configurations or expect hosts to decrypt secrets until each host has a real,
persisted post-quantum identity, its public key is added to the relevant rules,
and the secrets are rekeyed accordingly.

`age.requirePostQuantum = true` is enabled in the shared NixOS agenix module.
Host builds verify that enabled secret files use post-quantum encryption.

## Rekeyed secrets

- `anemoi-nix-cache-key.age`
- `apollo-authelia-jwt-secret.age`
- `apollo-authelia-oidc-issuer-private-key.age`
- `apollo-authelia-session-secret.age`
- `apollo-authelia-storage-encryption-key.age`
- `apollo-grafana-authelia-oidc-hmac-secret.age`
- `apollo-grafana-oidc-secret-key.age`
- `apollo-grafana-secret-key.age`
- `apollo-postfix-sasl-passwd.age`
- `apollo-postfix-smtp-generic-maps.age`
- `artemis-cifs-credential.age`
- `athena-sing-box-default-out.age`
- `demeter-default.keytab.age`
- `demeter-hci-binary-caches.age`
- `demeter-hci-secrets-json.age`
- `demeter-hci-token.age`
- `demeter-nix-cache-key.age`
- `dionysus-apollo-smb-credential.age`
- `dionysus-nix-cache-key.age`
- `github-runner-token-chfanghr-dotfiles-v2.age`
- `hestia-ap-password.age`
- `hestia-nix-cache-key.age`
- `minecraft.keytab.age`
- `oizys-pap-password.age`
- `oizys-sing-box-default-out.age`
- `persephone-default.keytab.age`
- `persephone-nix-cache-key.age`
- `thaumas-wireless-conf.age`
- `vpn-gateway-experimental-proxy-out.age`
- `yotsuba.key.age`
- `zrepl-hestia.snow-dace.ts.net.key.age`
- `zrepl-persephone.snow-dace.ts.net.key.age`

The two `zrepl-*.crt` certificate files are not encrypted age secrets and were
not changed.
