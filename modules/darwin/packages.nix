{
  flake.modules.darwin.packages =
    { lib, pkgs, ... }:
    {
      environment = {
        # NOTE: these packages are available for all users on the system
        systemPackages = with pkgs; [
          curl
          fd
          git
          htop
          just
          nixfmt
          ripgrep
          wget
          zellij
        ];

        variables = {
          # make neovim the Man's pager
          MANPAGER = "nvim --clean +Man!";
          # on darwin, nixpkgs' git does not read /etc/gitconfig by default
          GIT_CONFIG_SYSTEM = "/etc/gitconfig";
        };

        # nix-darwin has no `programs.git`
        etc.gitconfig.text = lib.generators.toGitINI {
          alias.lola = "log --graph --decorate --pretty=oneline --abbrev-commit --all";
          credential.helper = "cache --timeout=10800";
          safe.directory = "/etc/darwin/home";
        };
      };
    };
}
