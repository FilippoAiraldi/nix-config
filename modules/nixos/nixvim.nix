# Minimal neovim for all users; the full config lives in modules/home/nixvim.
{ inputs, ... }:
{
  imports = [
    inputs.nixvim.nixosModules.nixvim
    ../home/nixvim/autocmds.nix
    ../home/nixvim/keymaps.nix
    ../home/nixvim/opts.nix
    ../home/nixvim/plugins/lsp.nix
  ];

  programs.nixvim = {
    enable = true;
    enableMan = true;
    defaultEditor = true;
  };
}
