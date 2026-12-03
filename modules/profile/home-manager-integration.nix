{ config, ... }:
let
  inherit (config.flake.modules) homeManager;
in
{
  flake.modules.generic.homeManagerIntegration =
    { config, ... }:
    {
      home-manager = {
        sharedModules = [ homeManager.base ];
        useGlobalPkgs = true;
        useUserPackages = true;
        users.${config.primaryUser}.home.stateVersion = "26.05";
      };
    };
}
