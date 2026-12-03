let
  mkCommonPkgs =
    pkgs: with pkgs; [
      curl
      fd
      htop
      just
      nixfmt
      ripgrep
      wget
      zellij
    ];

  # make neovim the Man's pager (nixvim is installed for all users; see modules/base.nix)
  manpager = "nvim --clean +Man!";

  mkGitConfig = safeDirectory: {
    alias.lola = "log --graph --decorate --pretty=oneline --abbrev-commit --all";
    credential.helper = "cache --timeout=10800";
    safe.directory = safeDirectory;
  };
in
{
  flake.modules.nixos.packages =
    { pkgs, ... }:
    {
      environment = {
        localBinInPath = true;
        systemPackages =
          mkCommonPkgs pkgs
          ++ (with pkgs; [
            dig
            dnsutils
            gnumake
            jq
            wl-clipboard
            xclip
          ]);
        sessionVariables.MANPAGER = manpager;
      };

      programs.git = {
        enable = true;
        config = mkGitConfig "/etc/nixos/home";
      };
    };

  flake.modules.darwin.packages =
    { lib, pkgs, ... }:
    {
      environment = {
        systemPackages = (mkCommonPkgs pkgs) ++ [ pkgs.git ];
        variables = {
          MANPAGER = manpager;
          # on darwin, nixpkgs' git does not read /etc/gitconfig by default
          GIT_CONFIG_SYSTEM = "/etc/gitconfig";
        };

        # nix-darwin has no `programs.git`, so write /etc/gitconfig directly
        etc.gitconfig.text = lib.generators.toGitINI (mkGitConfig "/etc/darwin/home");
      };
    };
}