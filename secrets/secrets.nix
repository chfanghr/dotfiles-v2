let
  master = ./master.pub;
in {
  "anemoi-nix-cache-key.age".publicKeys = [master];
  "apollo-authelia-jwt-secret.age".publicKeys = [master];
  "apollo-authelia-oidc-issuer-private-key.age".publicKeys = [master];
  "apollo-authelia-session-secret.age".publicKeys = [master];
  "apollo-authelia-storage-encryption-key.age".publicKeys = [master];
  "apollo-grafana-authelia-oidc-hmac-secret.age".publicKeys = [master];
  "apollo-grafana-oidc-secret-key.age".publicKeys = [master];
  "apollo-grafana-secret-key.age".publicKeys = [master];
  "apollo-postfix-sasl-passwd.age".publicKeys = [master];
  "apollo-postfix-smtp-generic-maps.age".publicKeys = [master];
  "artemis-cifs-credential.age".publicKeys = [master];
  "athena-sing-box-default-out.age".publicKeys = [master];
  "demeter-default.keytab.age".publicKeys = [master];
  "demeter-hci-binary-caches.age".publicKeys = [master];
  "demeter-hci-secrets-json.age".publicKeys = [master];
  "demeter-hci-token.age".publicKeys = [master];
  "demeter-nix-cache-key.age".publicKeys = [master];
  "dionysus-apollo-smb-credential.age".publicKeys = [master];
  "dionysus-nix-cache-key.age".publicKeys = [master];
  "github-runner-token-chfanghr-dotfiles-v2.age".publicKeys = [master];
  "hestia-ap-password.age".publicKeys = [master];
  "hestia-nix-cache-key.age".publicKeys = [master];
  "minecraft.keytab.age".publicKeys = [master];
  "oizys-pap-password.age".publicKeys = [master];
  "oizys-sing-box-default-out.age".publicKeys = [master];
  "persephone-default.keytab.age".publicKeys = [master];
  "persephone-nix-cache-key.age".publicKeys = [master];
  "thaumas-wireless-conf.age".publicKeys = [master];
  "vpn-gateway-experimental-proxy-out.age".publicKeys = [master];
  "yotsuba.key.age".publicKeys = [master];
  "zrepl-hestia.snow-dace.ts.net.key.age".publicKeys = [master];
  "zrepl-persephone.snow-dace.ts.net.key.age".publicKeys = [master];
}
