{ lib, ... }:
{
  imports = [
    ./git.nix
    ./packages.nix
    ./shell.nix
    ./zellij.nix
  ];

  home.stateVersion = lib.mkDefault "26.05";
}
