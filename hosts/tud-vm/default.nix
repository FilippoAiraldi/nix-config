{
  imports = [
    ./hardware.nix
    ../../modules/nixos/base.nix
    ../../modules/nixos/desktop
    ../../modules/nixos/workstation.nix
  ];

  networking.hostName = "tud-vm";
  user.name = "fairaldi";
  system.stateVersion = "26.05";

  # just for enabling guest tools in the VM
  virtualisation.vmware.guest.enable = true;
}
