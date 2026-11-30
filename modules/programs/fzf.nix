{
  flake.modules.homeManager.fzf =
    { lib, pkgs, ... }:
    let
      copyCmd =
        if pkgs.stdenv.hostPlatform.isDarwin then
          "/usr/bin/pbcopy"
        else
          lib.getExe' pkgs.wl-clipboard "wl-copy";
    in
    {
      programs = {
        fzf = {
          enable = true;
          enableBashIntegration = true;

          defaultCommand = "${lib.getExe pkgs.fd} --type f --hidden --follow --exclude .git";
          defaultOptions = [
            "--bind '?:toggle-preview'"
            "--bind 'ctrl-o:execute(nvim -- {+})'"
            "--bind 'ctrl-y:execute-silent(echo {+} | ${copyCmd})'"
            "--height=40%"
            "--info=inline"
            "--multi"
            "--preview '( [[ -f {} ]] && (${lib.getExe pkgs.bat} --line-range :200 --color=always --style=numbers,changes {} || head -200 {}) || [[ -d {} ]] && (${lib.getExe pkgs.eza} -la --color=always --icons=always --group-directories-first {}) || ls -la --color=always {} || echo {} ) 2> /dev/null | head -200'"
          ];
        };

        bat.enable = true;
        eza.enable = true;
        fd.enable = true;
      };
    };
}
