let
  TCPandUDPports = [
    443
    25565
  ];
in
{
  networking = {
    useDHCP = false;

    interfaces.eth0.ipv4.addresses = [
      {
        address = "159.195.63.29";
        prefixLength = 22;
      }
    ];

    defaultGateway = {
      address = "159.195.60.1";
      interface = "eth0";
    };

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
