{ config, ... }:
{
  sops.secrets.searxng-env = { };

  # searXNG (metasearch engine)
  # https://wiki.nixos.org/wiki/SearXNG
  # https://docs.searxng.org/admin/settings/index.html
  services.searx = {
    enable = true;
    environmentFile = config.sops.secrets.searxng-env.path;
    settings.search.formats = [
      "html"
      "json" # needed by Open-WebUI (see ./ai-chat/webui.nix)
    ];
    settings.server = {
      bind_address = "127.0.0.1";
      port = 3003;
      limiter = false;
      public_instance = false;
    };
  };
  # services.websurfx = {
  #   enable = true;
  #   settings = {
  #     binding_ip = "127.0.0.1";
  #     port = 3003;
  #     http_cache_expiry_time = 60;
  #   };
  # };
}
