{
  modulesPath,
  lib,
  secrets,
  config,
  ...
}: let
  inherit (lib) mkForce;

  tailscaleAuthKey = "tailscale-auth-key";
in {
  imports = [
    "${modulesPath}/virtualisation/linode-config.nix"
    ../../modules/nixos/common
  ];

  networking.hostName = "Crinisus";

  dotfiles = {
    shared.props = {
      locationName = "mars";
      purposes.lightweight = true;
    };

    nixos.props = {
      nix.roles.consumer = true;
      users.rootAccess = true;
      hardware.cpu.amd = true;
    };
  };

  users.users = {
    fanghr.hashedPassword = "$y$j9T$MN85T4L/wO.YpZwwEHoOT.$LeB2bLEyIvjhXdB6AGQKeXlWGuugIwRQwqy0OwIcfTA";
    root.hashedPassword = "$y$j9T$GAcD6WTbAhBDM35yNOJSV.$mCCsuY5E/8/2eBDBhssnuSjrWbpH2/wzieL9Gkl1Zy1";
  };

  services = {
    openssh.openFirewall = true;
    fail2ban.enable = true;
    tailscale = {
      openFirewall = true;
      extraSetFlags = [
        "--advertise-exit-node"
      ];
      useRoutingFeatures = mkForce "server";
      authKeyFile = config.age.secrets.${tailscaleAuthKey}.path;
    };
    smartd.enable = mkForce false;
  };

  networking = {
    useNetworkd = true;
    nftables.enable = true;
    firewall.enable = true;
  };

  age.secrets.${tailscaleAuthKey}.file = "${secrets}/crinisus-tailscale-auth-key.pub.age";
}
