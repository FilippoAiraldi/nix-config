# Personal machines (opt-in): SSH agent plus user secrets and coding agent.
{ config, ... }:
{
  programs.ssh = {
    enableAskPassword = false;
    forwardX11 = false;

    startAgent = true;
    agentTimeout = "3h";
  };

  home-manager.users.${config.user.name}.imports = [
    ../home/pi-coding-agent
    ../home/secrets.nix
    ../home/ssh.nix
  ];
}
