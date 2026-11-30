{ lib, pkgs, ... }:
{
  boot.initrd.availableKernelModules = [
    "ata_piix"
    "mptspi"
    "uhci_hcd"
    "ehci_pci"
    "ahci"
    "sd_mod"
    "sr_mod"
  ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/2b957ae9-f056-4941-a31a-cd3a913f2fe1";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/7664-A9E4";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ];
  };

  swapDevices = [
    { device = "/dev/disk/by-uuid/d279159f-fdd5-42fa-bb61-1d66eccf39dc"; }
  ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  # Intel GPU
  boot.initrd.kernelModules = [ "i915" ];
  hardware.graphics.extraPackages = with pkgs; [
    intel-vaapi-driver
    intel-media-driver
    intel-compute-runtime
    vpl-gpu-rt
  ];
}
