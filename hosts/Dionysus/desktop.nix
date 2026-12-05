{
  pkgs,
  lib,
  inputs,
  ...
}: let
  tuigreetConfigFile = (pkgs.formats.toml {}).generate "tuigreet.toml" {
    display.show_time = true;
    user_menu.enabled = true;
    secret.mode = "characters";
    outputs = [
      {
        connector = "DP-4";
        primary = true;
      }
      {
        connector = "DP-3";
        enabled = false;
      }
    ];
    session.default_session = "umbriel";
  };
in {
  programs.umbriel.enable = true;

  services.greetd.settings.default_session.command = "${pkgs.tuigreet}/bin/tuigreet --config ${tuigreetConfigFile}";

  home-manager.users.fanghr = {
    imports = [
      inputs.umbriel.homeModules.default
      inputs.luciole.homeModules.default
    ];

    programs.luciole.enable = true;

    programs.umbriel = {
      enable = true;
      settings = {
        general.autostart = ["noctalia" "tether-gtk --tray"];
        environment.NIXOS_OZONE_WL = "1";
        layout.mode = "scrolling";
        appearance = {
          prefer_no_csd = true;
          border_width = 2;
          corner_radius = 20;
          blur = {
            enabled = true;
            optimized = true;
            passes = 2;
            radius = 3;
            noise = 0.03;
            saturation = 1.0;
          };
        };
        events.lid_close = "noctalia msg session lock-and-suspend";
        output."DP-3" = {
          mode = "3840x2160@240.016";
          transform = "90";
          position = [0 0];
          scale = 1.25;
          hdr = "auto";
        };
        output."DP-4" = {
          mode = "3840x2160@240.016";
          focus_at_startup = true;
          position = [1728 672];
          scale = 1.25;
          hdr = "auto";
        };
        keybinds = {
          "Mod+Q" = "window-close";
          "Mod+Left" = "window-focus-left";
          "Mod+Right" = "window-focus-right";

          "Mod+Space" = "spawn noctalia msg panel-toggle launcher";
          "Mod+S" = "spawn noctalia msg panel-toggle control-center";
          "Mod+Comma" = "spawn noctalia msg settings-toggle";
          "Mod+Tab" = "spawn noctalia msg window-switcher";
          "Super+Control+Q" = "spawn noctalia msg session lock";

          "XF86AudioRaiseVolume" = "spawn noctalia msg volume-up";
          "XF86AudioLowerVolume" = "spawn noctalia msg volume-down";
          "XF86AudioMute" = "spawn noctalia msg volume-mute";
          "XF86MonBrightnessUp" = "spawn noctalia msg brightness-up";
          "XF86MonBrightnessDown" = "spawn noctalia msg brightness-down";

          "Mod+F" = "window-toggle-fullscreen";
          "Mod+WheelDown" = "workspace-next";
          "Mod+WheelUp" = "workspace-previous";
          "Mod+WheelLeft" = "window-focus-left";
          "Mod+WheelRight" = "window-focus-right";
          "Mod+Shift+Right" = "window-move-to-output-right";
          "Mod+Shift+Left" = "window-move-to-output-left";
          "Mod+Alt+Right" = "column-move-right";
          "Mod+Alt+Left" = "column-move-left";
          "Mod+Shift+M" = "window-toggle-maximize-to-edges";
          "Mod+Shift+4" = "spawn noctalia msg screenshot-region";
          "Mod+Shift+3" = "spawn noctalia msg screenshot-fullscreen";
        };
        window_rule = [
          {blur = true;}
          {
            match.app_id = "^dev.noctalia.Noctalia$";
            default_floating = true;
            default_floating_size_px = {
              width = 1080;
              height = 920;
            };
          }
          {
            match.app_id = "^steam$";
            match.title = "^notificationtoasts_\\d+_desktop$";
            default_position = {
              x = 10;
              y = 10;
              anchor = "bottom_right";
            };
            default_focused = false;
            default_pinned = true;
          }
        ];
        layer_rule = [
          {
            match.namespace = ''^noctalia-(bar-[^"]+|notification|dock|panel|attached-panel|osd)$'';
            blur = true;
            blur_ignore_alpha = 0.4;
            blur_optimized = false;
          }
          {
            match.namespace = ''^noctalia-(notification|dock|panel|attached-panel|osd)$'';
            blur_optimized = false;
          }
        ];
      };
    };

    programs.noctalia.settings = {
      theme.templates.builtin_ids =
        lib.mkAfter ["umbriel" "luciole"];
      dock.pinned = ["org.wezfurlong.wezterm" "chromium-browser" "dev.noctalia.luciole"];
    };
    wayland.windowManager.niri.settings = {
      environment = {
        NIXOS_OZONE_WL = "1";
      };

      _children = [
        {
          spawn-at-startup = "tether-gtk --tray";
        }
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
      shell.avatar_path = pkgs.fetchurl {
        url = "https://avatars.githubusercontent.com/u/40087668?v=4&size=512";
        sha256 = "14sw5c11m4bd894slfgxwkysxd3bmxrls94f1ngcm3404jd61iy2";
      };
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

    programs.mpv = {
      enable = true;
      config.hwdec = "auto";
      package = pkgs.mpv.override {
        mpv-unwrapped = pkgs.mpv-unwrapped.override {waylandSupport = true;};
      };
      scripts = with pkgs.mpvScripts; [
        mpris
        uosc
      ];
    };

    home.packages = [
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

    # desktopManager.gnome.enable = true;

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

  programs.appimage = {
    enable = true;
    binfmt = true;
  };
}
