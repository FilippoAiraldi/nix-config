{
  perSystem = { pkgs, ... }: { formatter = pkgs.nixfmt-tree; };
  systems = [ "x86_64-linux" ];
}
