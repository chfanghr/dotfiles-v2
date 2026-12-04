{
  pkgs,
  lib,
  config,
  ...
}:
lib.mkIf (config.dotfiles.shared.props.location.networking.lan.ipv4.prefixLength
  != null
  && config.dotfiles.nixos.networking.lanInterfaces != [])
{
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    settings = {
      publish = {
        "disable-publishing" = false;
        publish-workstation = true;
        publish-hinfo = true;
        publish-domain = true;
        publish-addresses = true;
      };
      server = {
        allow-interfaces = config.dotfiles.nixos.networking.lanInterfaces;
        use-ipv6 = true;
      };
    };
    extraServiceFiles = {
      ssh = "${pkgs.avahi}/etc/avahi/services/ssh.service";
      sftp = "${pkgs.avahi}/etc/avahi/services/sftp-ssh.service";
    };
  };
}
