{ config, ... }:
{
  networking.networkmanager.enable = true;
  users.users.${config.user.name}.extraGroups = [ "networkmanager" ];
}
