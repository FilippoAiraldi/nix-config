{ lib, ... }:
{
  imports = [
    ./git.nix
    ./nixvim
    ./packages.nix
    ./shell.nix
    ./zellij.nix
  ];

  home.stateVersion = lib.mkDefault "26.05";
}
