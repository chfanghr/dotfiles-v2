{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkEnableOption mkIf mkOption types mdDoc getExe' escapeShellArg;

  cfg = config.services.generate-age-identity;
  ageKeygen = getExe' pkgs.age "age-keygen";
in {
  options.services.generate-age-identity = {
    enable =
      mkEnableOption (mdDoc "generate an age identity on first boot")
      // {
        default = true;
      };

    outputDirectory = mkOption {
      type = types.path;
      default = "/etc/secrets";
      description = mdDoc "Directory in which to store the age identity.";
    };

    privateKeyPath = mkOption {
      type = types.path;
      default = "${cfg.outputDirectory}/age-identity";
      description = mdDoc "Path at which to store the age private key.";
    };

    publicKeyPath = mkOption {
      type = types.path;
      default = "${cfg.outputDirectory}/age-identity.pub";
      description = mdDoc "Path at which to store the age public key.";
    };
  };

  config = mkIf cfg.enable {
    systemd.services.generate-age-identity = {
      wantedBy = ["multi-user.target"];
      serviceConfig = {
        RemainAfterExit = true;
        Type = "oneshot";
        User = "root";
        Group = "root";
      };
      script = ''
        output_directory=${escapeShellArg (toString cfg.outputDirectory)}
        private_key_path=${escapeShellArg (toString cfg.privateKeyPath)}
        public_key_path=${escapeShellArg (toString cfg.publicKeyPath)}

        install -d -o root -g root -m 755 "$output_directory"
        install -d -o root -g root -m 700 "$(dirname "$private_key_path")"
        install -d -o root -g root -m 755 "$(dirname "$public_key_path")"

        if [ ! -e "$private_key_path" ]; then
          ${ageKeygen} -o "$private_key_path"
        fi

        chown root:root "$private_key_path"
        chmod 400 "$private_key_path"
        install -o root -g root -m 444 <(${ageKeygen} -y "$private_key_path") "$public_key_path"
      '';
    };
  };
}
