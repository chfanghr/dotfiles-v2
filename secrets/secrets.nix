let
  mockHost = ./mock-host-key.pub;
in {
  "anemoi-nix-cache-key.age".publicKeys = [mockHost];
  "apollo-authelia-jwt-secret.age".publicKeys = [mockHost];
  "apollo-authelia-oidc-issuer-private-key.age".publicKeys = [mockHost];
  "apollo-authelia-session-secret.age".publicKeys = [mockHost];
  "apollo-authelia-storage-encryption-key.age".publicKeys = [mockHost];
  "apollo-grafana-authelia-oidc-hmac-secret.age".publicKeys = [mockHost];
  "apollo-grafana-oidc-secret-key.age".publicKeys = [mockHost];
  "apollo-grafana-secret-key.age".publicKeys = [mockHost];
  "apollo-postfix-sasl-passwd.age".publicKeys = [mockHost];
  "apollo-postfix-smtp-generic-maps.age".publicKeys = [mockHost];
  "artemis-cifs-credential.age".publicKeys = [mockHost];
  "athena-sing-box-default-out.age".publicKeys = [mockHost];
  "demeter-default.keytab.age".publicKeys = [mockHost];
  "demeter-hci-binary-caches.age".publicKeys = [mockHost];
  "demeter-hci-secrets-json.age".publicKeys = [mockHost];
  "demeter-hci-token.age".publicKeys = [mockHost];
  "demeter-nix-cache-key.age".publicKeys = [mockHost];
  "dionysus-apollo-smb-credential.age".publicKeys = [mockHost];
  "dionysus-nix-cache-key.age".publicKeys = [mockHost];
  "github-runner-token-chfanghr-dotfiles-v2.age".publicKeys = [mockHost];
  "hestia-ap-password.age".publicKeys = [mockHost];
  "hestia-nix-cache-key.age".publicKeys = [mockHost];
  "minecraft.keytab.age".publicKeys = [mockHost];
  "oizys-pap-password.age".publicKeys = [mockHost];
  "oizys-sing-box-default-out.age".publicKeys = [mockHost];
  "persephone-default.keytab.age".publicKeys = [mockHost];
  "persephone-nix-cache-key.age".publicKeys = [mockHost];
  "thaumas-wireless-conf.age".publicKeys = [mockHost];
  "vpn-gateway-experimental-proxy-out.age".publicKeys = [mockHost];
  "yotsuba.key.age".publicKeys = [mockHost];
  "zrepl-hestia.snow-dace.ts.net.key.age".publicKeys = [mockHost];
  "zrepl-persephone.snow-dace.ts.net.key.age".publicKeys = [mockHost];
}
