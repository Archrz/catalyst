{ pkgs, username, ... }:
{
  users.users.${username}.extraGroups = [ "libvirtd" ];

  virtualisation.libvirtd.enable = true;

  nixpkgs.config.permittedInsecurePackages = [ "cloud-hypervisor-53.1" ];

  environment.systemPackages = with pkgs; [
    vagrant
    cdrtools
    cloud-init
    cloud-utils
  ];
}
