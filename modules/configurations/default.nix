{
  inputs,
  lib,
  config,
  ...
}:
let
  mkConfigurationsOption =
    kind:
    lib.mkOption {
      type = lib.types.lazyAttrsOf (
        lib.types.submodule {
          options.module = lib.mkOption {
            type = lib.types.deferredModule;
            default = { };
            description = "${kind} module for this configuration";
          };
        }
      );
      default = { };
      description = "${kind} system configurations";
    };
  mkChecks =
    prefix:
    lib.mapAttrsToList (
      name: built: {
        ${built.config.nixpkgs.hostPlatform.system}."${prefix}-${name}" =
          built.config.system.build.toplevel;
      }
    );

  mkSystems =
    { builder, extraModules }:
    lib.mapAttrs (_: cfg: builder { modules = extraModules ++ [ cfg.module ]; });

  darwinConfigurations = mkSystems {
    builder = inputs.nix-darwin.lib.darwinSystem;
    extraModules = [
      inputs.home-manager.darwinModules.home-manager
      { nixpkgs.hostPlatform = lib.mkDefault "aarch64-darwin"; }
    ];
  } config.configurations.darwin;

  nixosConfigurations = mkSystems {
    builder = inputs.nixpkgs.lib.nixosSystem;
    extraModules = [ inputs.home-manager.nixosModules.home-manager ];
  } config.configurations.nixos;

  wslConfigurations = mkSystems {
    builder = inputs.nixpkgs.lib.nixosSystem;
    extraModules = [
      inputs.nixos-wsl.nixosModules.default
      inputs.home-manager.nixosModules.home-manager
      { wsl.enable = lib.mkDefault true; }
    ];
  } config.configurations.wsl;
in
{
  options.configurations = {
    darwin = mkConfigurationsOption "nix-darwin";
    nixos = mkConfigurationsOption "NixOS";
    wsl = mkConfigurationsOption "NixOS-WSL";
  };

  config.flake = {
    inherit darwinConfigurations;
    nixosConfigurations = lib.attrsets.unionOfDisjoint nixosConfigurations wslConfigurations;
    checks = lib.mkMerge (
      mkChecks "darwin" darwinConfigurations
      ++ mkChecks "nixos" nixosConfigurations
      ++ mkChecks "wsl" wslConfigurations
    );
  };
}
