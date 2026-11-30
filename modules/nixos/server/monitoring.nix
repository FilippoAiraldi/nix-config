{ config, lib, ... }:
let
  cfg = config.services;
  caddyPorts = [
    cfg.caddy.httpPort
    cfg.caddy.httpsPort
  ];
  domain = "${config.networking.hostName}.home";
  every = "5m";

  localhost = port: "127.0.0.1:${toString port}";

  # localhost check of a service
  local = name: address: {
    name = "${name} (local)";
    group = "services";
    url = "http://${address}/";
    interval = every;
    conditions = [ "[STATUS] < 400" ];
  };

  # end-to-end check through Caddy (DNS + TLS + proxy)
  viaCaddy = name: {
    name = "${name} (Caddy)";
    group = "caddy";
    url = "https://${name}.${domain}/";
    interval = every;
    client.insecure = true; # Caddy's internal CA is not trusted by the Gatus process
    conditions = [ "[STATUS] < 400" ];
  };
in
{
  sops.secrets.grafana-secret-key = { };

  services = {
    # health monitoring of endpoints and DNS resolvers
    gatus = {
      enable = true;
      settings = {
        web = {
          address = "127.0.0.1";
          port = 3001;
        };
        metrics = true;

        endpoints =
          # Caddy checks on itself
          map (port: {
            name = "Caddy port ${toString port}";
            group = "caddy";
            url = "tcp://127.0.0.1:${toString port}";
            interval = every;
            conditions = [ "[CONNECTED] == true" ];
          }) caddyPorts
          ++ [
            # DNS checks
            {
              name = "DNS via Pi-hole";
              group = "dns";
              url = "127.0.0.1";
              interval = every;
              dns = {
                query-name = "nixos.org";
                query-type = "A";
              };
              conditions = [ "[DNS_RCODE] == NOERROR" ];
            }
            {
              name = "DNS via Unbound";
              group = "dns";
              url = localhost cfg.unbound.settings.server.port;
              interval = every;
              dns = {
                query-name = "nixos.org";
                query-type = "A";
              };
              conditions = [ "[DNS_RCODE] == NOERROR" ];
            }
            {
              name = "Pi-hole blocking";
              group = "dns";
              url = "127.0.0.1";
              interval = every;
              dns = {
                query-name = "doubleclick.net";
                query-type = "A";
              };
              conditions = [ "[BODY] == 0.0.0.0" ];
            }
            {
              name = "Wildcard DNS for Caddy";
              group = "dns";
              url = "127.0.0.1";
              interval = every;
              dns = {
                query-name = "gatus.${domain}";
                query-type = "A";
              };
              conditions = [
                "[DNS_RCODE] == NOERROR"
                "[BODY] == ${config.lan.ipAddress}"
              ];
            }

            # direct localhost checks
            (local "AI Chat" (localhost cfg.ollama.port))
            (local "AI Chat Open-WebUI" (localhost cfg.open-webui.port))
            (local "Grafana" (localhost cfg.grafana.settings.server.http_port))
            (local "Pi-Hole Web" (localhost (lib.removeSuffix "s" cfg.pihole-web.ports)))
            (local "SearXNG" (localhost cfg.searx.settings.server.port))
            (local "Syncthing" cfg.syncthing.guiAddress)

            # end-to-end through Caddy
            (viaCaddy "ai-chat")
            (viaCaddy "ai-chat-webui")
            (viaCaddy "grafana")
            (viaCaddy "pihole")
            (viaCaddy "searxng")
            (viaCaddy "syncthing")
            (viaCaddy "gatus")
          ];
      };
    };

    # resource usage monitor
    prometheus = {
      enable = true;
      listenAddress = "127.0.0.1";
      port = 9090;
      retentionTime = "90d";
      globalConfig.scrape_interval = "30s";

      exporters.node = {
        enable = true;
        listenAddress = "127.0.0.1";
        port = 9100;
        enabledCollectors = [
          "logind"
          "systemd"
        ];
      };

      scrapeConfigs = [
        {
          job_name = "node";
          static_configs = [
            { targets = [ (localhost cfg.prometheus.exporters.node.port) ]; }
          ];
        }
        {
          job_name = "gatus";
          static_configs = [
            { targets = [ (localhost cfg.gatus.settings.web.port) ]; }
          ];
        }
      ];
    };

    # dashboard for Prometheus. These are the dashboards I use:
    # - Prometheus: dashboard ID 1860
    # - Gatus: import from https://github.com/TwiN/gatus/blob/master/.examples/docker-compose-grafana-prometheus/grafana/provisioning/dashboards/gatus.json
    grafana = {
      enable = true;
      settings = {
        server = {
          http_addr = "127.0.0.1";
          http_port = 3000;
        };
        security.secret_key = "$__file{/run/credentials/grafana.service/secret_key}";
      };
      provision = {
        enable = true;
        datasources.settings.datasources = [
          {
            name = "Prometheus";
            type = "prometheus";
            uid = "prometheus";
            url = "http://${localhost cfg.prometheus.port}";
            isDefault = true;
            editable = false;
          }
        ];
      };
    };
  };

  # copy Grafana's secret key
  systemd.services.grafana.serviceConfig.LoadCredential = [
    "secret_key:${config.sops.secrets.grafana-secret-key.path}"
  ];
}
