{
  programs = {
    bash = {
      enable = true;
      shellAliases = {
        ls = "eza"; # default view
        ll = "eza -bhl"; # long list
        la = "eza -abhl"; # all list
        lt = "eza --tree --level=2"; # tree
      };
    };

    eza = {
      enable = true;
      extraOptions = [
        "--group-directories-first"
        "--header"
        "--icons=always"
      ];
    };

    fzf = {
      enable = true;
      enableBashIntegration = true;

      defaultCommand = "fd --type f --hidden --follow --exclude .git";
      defaultOptions = [
        "--bind '?:toggle-preview'"
        "--bind 'ctrl-o:execute(nvim -- {+})'"
        "--height=40%"
        "--info=inline"
        "--multi"
        "--preview '( [[ -f {} ]] && (bat --line-range :200 --color=always --style=numbers,changes {} || head -200 {}) || [[ -d {} ]] && (eza -la --color=always --icons=always --group-directories-first {}) || ls -la --color=always {} || echo {} ) 2> /dev/null | head -200'"
      ];
    };

    # used by fzf's command and preview
    bat.enable = true;
    fd.enable = true;
  };
}
