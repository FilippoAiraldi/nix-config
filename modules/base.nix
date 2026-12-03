{ config, ... }:
let
  inherit (config.flake.modules) generic darwin nixos homeManager;
in
{
  flake.modules.nixos.core = {
    imports = [
      generic.homeManagerIntegration
      generic.hostName
      generic.isVM
      generic.nixSettings
      generic.primaryUser
      generic.profile
      nixos.locale
      nixos.nixvim
      nixos.packages
      nixos.shell
      nixos.users
    ];
    home-manager.sharedModules = [ homeManager.bash ];
  };

  flake.modules.nixos.personal = {
    imports = [
      nixos.core
      nixos.ssh
    ];
    home-manager.sharedModules = [
      homeManager.pi-coding-agent
      homeManager.secrets
      homeManager.ssh
    ];
  };

  flake.modules.nixos.personal-desktop.imports = [
    nixos.personal
    nixos.boot-desktop
    nixos.networking-desktop
    nixos.style
  ];

  flake.modules.nixos.server.imports = [
    nixos.core
    generic.localIPAddr
    nixos.ai-chat
    nixos.ai-chat-webui
    nixos.ai-decisions
    nixos.boot-server
    nixos.dns
    nixos.metasearch
    nixos.monitoring
    nixos.network-filesystem
    nixos.networking-server
    nixos.proxy
    nixos.power-cycle
    nixos.secrets
    nixos.services
  ];

  flake.modules.darwin.personal-desktop = {
    imports = [
      generic.homeManagerIntegration
      generic.hostName
      generic.nixSettings
      generic.primaryUser
      generic.profile
      darwin.locale
      darwin.nixvim
      darwin.packages
      darwin.shell
      darwin.users
    ];
    home-manager.sharedModules = [
      homeManager.pi-coding-agent
      homeManager.secrets
      homeManager.ssh
      homeManager.zsh
    ];
  };

  flake.modules.homeManager.base.imports = [
    generic.profile
    homeManager.eza
    homeManager.fzf
    homeManager.git
    homeManager.nixvim
    homeManager.packages
    homeManager.zellij
  ];
}
