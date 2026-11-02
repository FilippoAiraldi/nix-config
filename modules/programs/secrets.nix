# SOPS
# https://dl.thalheim.io
{ inputs, ... }:
{
  flake.modules.homeManager.secrets =
    { config, ... }:
    let
      keyFile = "${config.xdg.configHome}/sops-nix/age/key.txt";
    in
    {
      imports = [ inputs.sops-nix.homeManagerModules.sops ];

      home.sessionVariables.SOPS_AGE_KEY_FILE = keyFile;

      sops = {
        age.keyFile = keyFile;
        defaultSopsFile = ../../secrets + "/${config.home.username}.yaml";
        secrets = {
          "ssh/crappy-server/hostname" = { };
          "ssh/crappy-server-tailscale/hostname" = { };
          "ssh/olaf-tailscale/hostname" = { };
        };
      };

      # systemd.user.services.ssh-agent.Unit.After = [ "sops-nix.service" ];
    };
}
