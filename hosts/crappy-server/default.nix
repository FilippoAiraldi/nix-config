{
  imports = [
    ./hardware.nix
    ../../modules/nixos/base.nix
    ../../modules/nixos/server
  ];

  networking.hostName = "crappy-server";
  user.name = "fairaldi";
  system.stateVersion = "26.05";

  lan = {
    ipAddress = "192.168.68.100";
    # Interface names found via `ip link`.
    # Wifi interface was soft-blocked; had to manually unblock it once via `sudo rfkill unblock wifi`.
    interfaces = [
      "eno1"
      "wlo1"
    ];
  };

  # # support for nvidia gpu. since it's old, also the kernel must be quite old (https://nixos.wiki/wiki/Nvidia)
  # boot.kernelPackages = pkgs.linuxKernel.packages.linux_6_12;
  # hardware.graphics.enable = true;
  # services.xserver.videoDrivers = [ "nvidia" ];
  # hardware.nvidia = {
  #   modesetting.enable = true;
  #   open = false;
  #   nvidiaSettings = true;
  #   package = config.boot.kernelPackages.nvidiaPackages.legacy_470;
  # };
  # nixpkgs.config = {
  #   allowUnfree = true;
  #   nvidia.acceptLicense = true;
  # };
}
