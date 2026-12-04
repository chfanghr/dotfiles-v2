{
  inputs,
  config,
  ...
}: {
  imports = [
    inputs.nvf.homeModules.default
  ];

  programs.nvf = {
    enable = true;
    enableManpages = true;
    defaultEditor = true;
    settings = {
      imports = [./nvf.nix];
      custom = {inherit (config.dotfiles.shared.props.purposes) lightweight;};
    };
  };
}
