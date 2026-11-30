{ username, ... }:

{
  imports = [
    # Core
    ../../home
    ../../home/${username}/mango
    ../../home/${username}/gui.nix
    ../../home/${username}/mime.nix

    # Disk + Hardware
    ./disko.nix
    ./hardware.nix

    # Drivers
    ../../common/drivers/nvidia-gpu.nix
    ../../common/drivers/intel-cpu.nix

    # Common
    ../../common/boot.nix
    ../../common/core.nix
    ../../common/fonts.nix
    ../../common/services.nix
    ../../common/network.nix
    ../../common/docker.nix
    ../../common/tailscale.nix
    ../../common/desktop.nix
    ../../common/thunar.nix
    ../../common/media.nix
    ../../common/diagnostics.nix
    ../../common/packages.nix
    ../../common/pentest.nix
    ../../common/steam.nix
    ../../common/sunshine.nix
    ../../common/libvirt.nix
  ];

  home-manager.users.${username}.xdg.configFile = {
    "mango/extra.conf".source = ./mango/extra.conf;
  };

  networking = {
    hostName = "Silverbullet";
    networkmanager = {
      enable = true;
      settings."connection-10g" = {
        match-device = "interface-name:enp5s0";
        "ipv4.route-metric" = 50;
        "ipv6.route-metric" = 50;
      };
    };
    firewall = {
      enable = true;
      checkReversePath = "loose";
      allowedTCPPorts = [
        22
        53317
      ];
      allowedUDPPorts = [ 53317 ];
    };
  };

  boot.kernel.sysctl = {
    "net.ipv4.conf.all.arp_ignore" = 1;
    "net.ipv4.conf.all.arp_announce" = 2;
  };

  powerManagement.cpuFreqGovernor = "performance";
  nixpkgs.config.allowUnfree = true;
}
