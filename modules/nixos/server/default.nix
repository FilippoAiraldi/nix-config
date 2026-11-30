# Home server (opt-in).
{
  imports = [
    ./ai-chat
    ./ai-decisions
    ./boot.nix
    ./dns.nix
    ./metasearch.nix
    ./monitoring.nix
    ./network-filesystem.nix
    ./networking.nix
    ./power-cycle.nix
    ./proxy.nix
    ./secrets.nix
    ./services.nix
  ];
}
