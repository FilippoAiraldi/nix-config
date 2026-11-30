{ lib, ... }:
{
  imports = [
    ./git.nix
    ./packages.nix
    ./shell.nix
  ];

  home.stateVersion = lib.mkDefault "26.05";
}
