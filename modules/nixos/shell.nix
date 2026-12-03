{
  flake.modules.nixos.shell =
    { config, pkgs, ... }:
    {
      programs.bash.enable = true;
      users.users.${config.primaryUser}.shell = pkgs.bash;
      environment.pathsToLink = [ "/share/bash-completion" ];
    };

  flake.modules.darwin.shell =
    { config, pkgs, ... }:
    {
      programs.zsh.enable = true;
      users.users.${config.primaryUser}.shell = pkgs.zsh;
      environment.pathsToLink = [ "/share/zsh" ];
    };
}
