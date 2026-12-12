{...}: {
  imports = [
    ../../shared
    ./direnv.nix
    ./git.nix
    ./jj.nix
    ./nvim.nix
    ./opencode.nix
    ./ssh.nix
    ./zsh.nix
  ];

  home = {
    username = "fanghr";
    homeDirectory = "/Users/fanghr";
    stateVersion = "24.05";
  };

  programs.home-manager.enable = true;
}
