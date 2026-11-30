{
  flake.modules.nixos.users =
    { config, ... }:
    {
      users.users.${config.primaryUser} = {
        description = config.profile.fullName;
        extraGroups = [ "wheel" ];
        isNormalUser = true;
      };
    };

  flake.modules.darwin.users =
    { config, ... }:
    {
      users.users.${config.primaryUser}.home = "/Users/${config.primaryUser}";
      system.primaryUser = config.primaryUser;
    };
}
