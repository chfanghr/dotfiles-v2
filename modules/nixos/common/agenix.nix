{
  inputs,
  config,
  ...
}: {
  imports = [
    inputs.agenix.nixosModules.default
  ];

  age = {
    requirePostQuantum = true;
    identityPaths = [config.services.generate-age-identity.privateKeyPath];
  };
}
