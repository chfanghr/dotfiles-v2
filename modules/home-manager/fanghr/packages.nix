{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
lib.mkMerge [
  {
    home.packages = with pkgs; [
      # misc
      httpie
      usbutils
      bat
      htop
      netcat
      coreutils
      pinentry-curses
      psmisc
      jq
      gnumake
      treefmt
      ripgrep
      wakatime-cli
      tmux
      multimarkdown
      distrobox
      btop
      dua
      dig

      # nix
      nixpkgs-fmt
      alejandra
      nil
      nix-output-monitor
      nix-prefetch-github

      fastfetch
    ];
  }
  (
    lib.mkIf config.dotfiles.shared.props.purposes.graphical.desktop {
      home.packages = with pkgs; [
        pkgs.firefoxpwa

        spotify

        signal-desktop
        (pkgs.symlinkJoin {
          name = "telegram-desktop";
          paths = [pkgs.telegram-desktop];
          nativeBuildInputs = [pkgs.makeWrapper];
          postBuild = ''
            wrapProgram $out/bin/Telegram \
              --set-default QT_QPA_PLATFORM xcb
          '';
        })
        discord

        vlc

        zed-editor

        thunderbolt

        nautilus
        glib
        gnome-calculator
        gnome-calendar
        gnome-weather
        gnome-clocks
        gnome-logs
        gnome-font-viewer
        gnome-system-monitor
      ];
      nixpkgs.config.allowUnfreePredicate = pkg:
        builtins.elem (lib.getName pkg) [
          "spotify"
        ];
    }
  )
  (
    lib.mkIf config.dotfiles.shared.props.purposes.graphical.gaming {
      home.packages = with pkgs; [
        moonlight-qt
        (pkgs.writeShellScriptBin "wine-discord-rpc-bridge" ''
          ${inputs.rpc-bridge.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/bridge.sh $@
        '')
      ];
    }
  )
]
