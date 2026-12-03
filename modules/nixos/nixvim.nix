{ inputs, ... }:
let
  common = {
    imports = [
      ../programs/nixvim/_config/autocmds.nix
      ../programs/nixvim/_config/keymaps.nix
      ../programs/nixvim/_config/opts.nix
      ../programs/nixvim/_config/plugins/lsp.nix
    ];

    programs.nixvim = {
      enable = true;
      enableMan = true;
      defaultEditor = true;
    };
  };
in
{
  flake.modules.nixos.nixvim.imports = [
    inputs.nixvim.nixosModules.nixvim
    common
  ];

  flake.modules.darwin.nixvim.imports = [
    inputs.nixvim.nixDarwinModules.nixvim
    common
  ];
}