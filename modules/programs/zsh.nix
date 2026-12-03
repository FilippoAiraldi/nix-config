{
  flake.modules.homeManager.zsh = {
    programs.zsh = {
      enable = true;
      autosuggestion = {
        enable = true;
        strategy = [
          "history"
          "completion"
        ];
      };
      fastSyntaxHighlighting.enable = true;
      shellAliases = {
        ls = "eza"; # default view
        ll = "eza -bhl"; # long list
        la = "eza -abhl"; # all list
        lt = "eza --tree --level=2"; # tree
      };
    };
  };
}
