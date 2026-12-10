{pkgs, ...}: {
  networking = {
    hostName = "maia";
    networkmanager = {
      enable = true;
      wifi.backend = "iwd";
      plugins = with pkgs; [
        networkmanager-openconnect
        networkmanager-openvpn
      ];
    };

    nftables.enable = true;
    firewall = {
      enable = true;
      trustedInterfaces = [];
      allowedUDPPorts = [];
      interfaces.virbr0 = {
        # qemu vm libvirt
        allowedUDPPorts = [53 67];
        allowedTCPPorts = [53];
      };
      interfaces.virbr1 = {
        # qemu vm libvirt
        allowedUDPPorts = [53 67];
        allowedTCPPorts = [53];
      };
    };
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = false;
      };
      Policy = {
        AutoEnable = true;
      };
    };
  };
}
