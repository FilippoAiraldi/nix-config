# SOPS (each secret is declared in the module that uses it)
# https://dl.thalheim.io
{ inputs, ... }:
{
  imports = [ inputs.sops-nix.nixosModules.sops ];

  sops = {
    age.keyFile = "/var/lib/sops-nix/key.txt";
    defaultSopsFile = ../../../secrets/server.yaml;
    secrets.librechat-env = { };
  };
}
