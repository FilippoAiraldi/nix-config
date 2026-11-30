{ inputs, ... }:
{
  imports = [
    inputs.nixvim.homeModules.nixvim
    ./autocmds.nix
    ./keymaps.nix
    ./opts.nix
    ./plugins/brackets.nix
    ./plugins/colors.nix
    ./plugins/comments.nix
    ./plugins/fzf-lua.nix
    ./plugins/lines.nix
    ./plugins/lsp.nix
    ./plugins/treesitter.nix
    ./plugins/trouble.nix
    # ./plugins/wildmenu.nix
  ];

  programs.nixvim = {
    enable = true;
    enableMan = true;
    defaultEditor = true;
  };
}
