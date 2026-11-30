{ config, lib, ... }:
let
  cfg = config.services;
  domain = "${config.networking.hostName}.home";
  localhost = port: "127.0.0.1:${toString port}";

  mkVirtualHost = name: address: {
    name = "${name}.${domain}"; # e.g., gatus.crappy-server.home
    value.extraConfig = ''
      tls internal
      reverse_proxy ${address}
    '';
  };
in
{
  services.caddy = {
    enable = true;
    virtualHosts =
      # entries here have all the same setup
      lib.mapAttrs' mkVirtualHost {
        ai-chat-webui = localhost cfg.open-webui.port;
        ai-decisions = lib.head config.systemd.sockets.ai-decisions-proxy.listenStreams;
        gatus = localhost cfg.gatus.settings.web.port;
        grafana = localhost cfg.grafana.settings.server.http_port;
        searxng = localhost cfg.searx.settings.server.port;
        syncthing = cfg.syncthing.guiAddress;
      }
      //
      # entries below require special attention
      {
        "pihole.${domain}".extraConfig = ''
          tls internal
          reverse_proxy https://${localhost (lib.removeSuffix "s" cfg.pihole-web.ports)} {
            transport http {
              tls_insecure_skip_verify
            }
          }
        '';

        "ai-chat.${domain}".extraConfig =
          let
            host = localhost cfg.ollama.port;
          in
          ''
            tls internal
            reverse_proxy ${host} {
              header_up Host ${host}
            }
          '';
      };
  };

  networking.firewall.interfaces = lib.genAttrs config.lan.interfaces (_: {
    allowedTCPPorts = [
      cfg.caddy.httpPort
      cfg.caddy.httpsPort
    ];
  });
}
