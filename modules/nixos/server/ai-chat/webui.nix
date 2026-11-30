{ config, ... }:
{
  # Open-WebUI server
  # https://docs.openwebui.com/reference/env-configuration
  # https://docs.openwebui.com/features/chat-conversations/web-search/providers/searxng
  services.open-webui = {
    enable = true;
    port = 3008;
    environment = {
      OLLAMA_BASE_URL = "http://127.0.0.1:${toString config.services.ollama.port}";
      ENABLE_OPENAI_API = "False"; # only local models
      ENABLE_WEB_SEARCH = "True";
      WEB_SEARCH_ENGINE = "searxng";
      WEB_SEARCH_CONCURRENT_REQUESTS = "10";
      SEARXNG_QUERY_URL = "http://127.0.0.1:${toString config.services.searx.settings.server.port}/search?q=<query>";
      ANONYMIZED_TELEMETRY = "False";
      DO_NOT_TRACK = "True";
      SCARF_NO_ANALYTICS = "True";
    };
  };

  nixpkgs.config.allowUnfreePackages = [ "open-webui" ];
}
