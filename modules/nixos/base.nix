# Baseline shared by all hosts.
{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    inputs.home-manager.nixosModules.home-manager
    ./locale.nix
    ./nixvim.nix
    ./packages.nix
  ];

  options.user.name = lib.mkOption {
    type = lib.types.str;
    description = "Primary username for this system (set per host).";
  };

  config = {
    nixpkgs.config.allowUnfree = false;

    nix = {
      channel.enable = false;

      settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      optimise.automatic = true;
    };

    programs.bash.enable = true;

    users.users.${config.user.name} = {
      description = "Filippo Airaldi";
      extraGroups = [ "wheel" ];
      isNormalUser = true;
      shell = pkgs.bash;
    };

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      extraSpecialArgs = { inherit inputs; };
      users.${config.user.name}.imports = [ ../home/base.nix ];
    };
  };
}
