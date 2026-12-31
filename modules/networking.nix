let
  TCPandUDPports = [
    443
    25565
  ];
in
{
  boot.kernel.sysctl = {
    "net.ipv6.conf.eth0.accept_ra" = 1;
    "net.ipv6.conf.eth0.accept_ra_defrtr" = 1;
    "net.ipv6.conf.eth0.autoconf" = 0;
    "net.ipv6.conf.eth0.accept_ra_pinfo" = 0;
  };
  networking = {
    useDHCP = false;
    enableIPv6 = true;
    interfaces.eth0 = {
      ipv4.addresses = [
        {
          address = "159.195.63.29";
          prefixLength = 22;
        }
      ];
      ipv6.addresses = [
        {
          address = "2a0a:4cc0:c1:f711::1";
          prefixLength = 64;
        }
      ];
    };

    defaultGateway = {
      address = "159.195.60.1";
      interface = "eth0";
    };
    # defaultGateway6 = {
    #   address = "fe80::1";
    #   interface = "eth0";
    # };

    nameservers = [
      "46.38.252.230"
      "46.38.225.230"
      "2a03:4000:8000::fce6"
    ];
    hostName = "netcup";
    domain = "gregtech.eu";
    #fqdn = "gregtech.eu";
    firewall = {
      enable = true;
      allowedTCPPorts = [
        80
        22
      ]
      ++ TCPandUDPports;
      allowedUDPPorts = TCPandUDPports;
    };
  };

}
