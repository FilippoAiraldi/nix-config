{ config, lib, ... }:
{
  options.lan = {
    ipAddress = lib.mkOption {
      type = lib.types.str;
      description = "Local IP address of this system (set per host).";
      example = "192.168.68.100";
    };
    interfaces = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      description = "Network interfaces the firewall opens ports on (set per host; see `ip link`).";
      example = [
        "eno1"
        "wlo1"
      ];
    };
  };

  config = {
    sops.secrets.wireless = { };

    networking = {
      wireless = {
        enable = true;
        secretsFile = config.sops.secrets.wireless.path;
        networks."Our Little Home v2".pskRaw = "ext:psk_home";
      };

      useDHCP = false;
      interfaces = lib.genAttrs config.lan.interfaces (_: {
        useDHCP = true;
      });
    };
  };
}
