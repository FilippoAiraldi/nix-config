{ config, inputs, ... }:
{
  imports = [
    inputs.nixos-wsl.nixosModules.default
    ../../modules/nixos/base.nix
    ../../modules/nixos/workstation.nix
  ];

  networking.hostName = "tud-wsl";
  user.name = "fairaldi";
  nixpkgs.hostPlatform = "x86_64-linux";
  system.stateVersion = "25.11";

  # https://nix-community.github.io/NixOS-WSL/how-to/change-username.html
  wsl = {
    enable = true;
    defaultUser = config.user.name;
    interop.includePath = false;
  };
  users.users.${config.user.name}.uid = 1001; # solves a bug; found via `id -u fairaldi`
}
