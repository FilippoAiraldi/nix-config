{
  programs = {
    git = {
      enable = true;
      settings = {
        user = {
          name = "Filippo Airaldi";
          email = "filippoairaldi@gmail.com";
        };
        safe.directory = "/etc/nixos/home";
        pull.rebase = true;
      };
    };

    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        keep-plus-minus-markers = true;
        line-numbers = true;
        navigate = true;
      };
    };
  };
}
