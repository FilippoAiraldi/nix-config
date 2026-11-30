{
  perSystem = { pkgs, ... }: { formatter = pkgs.nixfmt-tree; };
  systems = [
    "aarch64-darwin"
    "x86_64-linux"
  ];
}
