with import ./public-keys; let
  mkSecret = publicKeys: {
    inherit publicKeys;
    armor = true;
  };
in {
  "anemoi-nix-cache-key.age" = mkSecret [master];
  "apollo-authelia-jwt-secret.age" = mkSecret [master apollo];
  "apollo-authelia-oidc-issuer-private-key.age" = mkSecret [master apollo];
  "apollo-authelia-session-secret.age" = mkSecret [master apollo];
  "apollo-authelia-storage-encryption-key.age" = mkSecret [master apollo];
  "apollo-grafana-authelia-oidc-hmac-secret.age" = mkSecret [master apollo];
  "apollo-grafana-oidc-secret-key.age" = mkSecret [master apollo];
  "apollo-grafana-secret-key.age" = mkSecret [master apollo];
  "apollo-postfix-sasl-passwd.age" = mkSecret [master apollo];
  "apollo-postfix-smtp-generic-maps.age" = mkSecret [master apollo];
  "artemis-cifs-credential.age" = mkSecret [master];
  "athena-sing-box-default-out.age" = mkSecret [master];
  "demeter-default.keytab.age" = mkSecret [master];
  "demeter-hci-binary-caches.age" = mkSecret [master];
  "demeter-hci-secrets-json.age" = mkSecret [master];
  "demeter-hci-token.age" = mkSecret [master];
  "demeter-nix-cache-key.age" = mkSecret [master];
  "dionysus-apollo-smb-credential.age" = mkSecret [master];
  "dionysus-nix-cache-key.age" = mkSecret [master];
  "github-runner-token-chfanghr-dotfiles-v2.age" = mkSecret [master];
  "hestia-ap-password.age" = mkSecret [master hestia];
  "hestia-nix-cache-key.age" = mkSecret [master hestia];
  "minecraft.keytab.age" = mkSecret [master];
  "oizys-pap-password.age" = mkSecret [master];
  "oizys-sing-box-default-out.age" = mkSecret [master];
  "persephone-default.keytab.age" = mkSecret [master];
  "persephone-nix-cache-key.age" = mkSecret [master];
  "thaumas-wireless-conf.age" = mkSecret [master];
  "vpn-gateway-experimental-proxy-out.age" = mkSecret [master];
  "yotsuba.key.age" = mkSecret [master];
  "zrepl-hestia.snow-dace.ts.net.key.age" = mkSecret [master hestia];
  "zrepl-persephone.snow-dace.ts.net.key.age" = mkSecret [master];
  "crinisus-tailscale-auth-key.pub.age" = mkSecret [master crinisus];
}
