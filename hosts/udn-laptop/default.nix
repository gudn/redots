{ config, ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];

  networking.hostName = "udn-laptop";

  redots = {
    desktop.enable = true;
    flipperzero.enable = true;
    libvirt.enable = true;
    pcap = {
      enable = true;
      dumpcap.enable = true;
      tcpdump.enable = true;
    };
  };

  services.xserver.videoDrivers = [
    "modesetting"
    "nvidia"
  ];

  hardware.nvidia = {
    open = false;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;

    modesetting.enable = true;
    powerManagement.enable = false;

    nvidiaSettings = true;

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };

      intelBusId = "PCI:0@0:2:0";
      nvidiaBusId = "PCI:3@0:0:0";
    };
  };

  users.users.udn = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "input"
      "dialout"
      "pcap"
      config.hardware.cpu.intel.sgx.provision.group
    ];
  };
  home-manager.users.udn = ./home;

  system.stateVersion = "25.05";
}
