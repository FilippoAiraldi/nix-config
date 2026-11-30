# SOPS
# https://dl.thalheim.io
{ config, inputs, ... }:
{
  imports = [ inputs.sops-nix.homeManagerModules.sops ];

  sops = {
    age.keyFile = "${config.xdg.configHome}/sops-nix/age/key.txt";
    defaultSopsFile = ../../secrets + "/${config.home.username}.yaml";
  };

  # systemd.user.services.ssh-agent.Unit.After = [ "sops-nix.service" ];
}
