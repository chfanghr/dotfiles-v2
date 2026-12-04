{
  pkgs,
  lib,
  ...
}: {
  home-manager.users.fanghr = {
    wayland.windowManager.niri.settings = {
      environment = {
        NIXOS_OZONE_WL = "1";
      };

      _children = [
        {
          output = {
            _args = ["DP-3"];
            mode = "3840x2160@240.016";
            transform = "90";
            position._props = {
              x = 0;
              y = 0;
            };
            scale = 1.25;
          };
        }
        {
          output = {
            _args = ["DP-4"];
            mode = "3840x2160@240.016";
            focus-at-startup = {};
            position._props = {
              x = 1728;
              y = 672;
            };
            scale = 1.25;
            # variable-refresh-rate = {};
          };
        }
      ];
    };

    programs.noctalia.settings = {
      shell.avatar_path = "/home/fanghr/.face";
      location.auto_locate = true;

      bar.default = {
        background_opacity = 0.45;
        end = [
          "media"
          "tray"
          "notifications"
          "clipboard"
          "network"
          "bluetooth"
          "volume"
          "brightness"
          "control-center"
          "session"
          "screenshot"
        ];
        margin_ends = 0;
        scale = 1.2;
        thickness = 35;
      };
    };

    programs.chromium = {
      enable = true;
      package = pkgs.chromium.override {enableWideVine = true;};
      extensions = [
        {id = "bgnkhhnnamicmpeenaelnjfhikgbkllg";} # AdGuard
        {id = "dhdgffkkebhmkfjojejmpbldmpobfkfo";} # Tempermonkey
      ];
    };

    home.packages = [
      pkgs.gcr_4
      pkgs.handbrake
      pkgs.yacreader
      pkgs.thunderbird
      pkgs.peazip
      pkgs.digikam
    ];

    services = {
      kdeconnect.enable = true;
      gpg-agent.pinentry.package = lib.mkForce pkgs.pinentry-gnome3;
    };
  };

  services = {
    sunshine = {
      enable = true;
      capSysAdmin = true;
      openFirewall = true;
    };

    desktopManager.gnome.enable = true;

    tumbler.enable = true;
  };

  programs.chromium = {
    enable = true;
    extraOpts = {
      "BrowserSignin" = 0;
      "SyncDisabled" = true;
    };
    enablePlasmaBrowserIntegration = true;
  };
}
