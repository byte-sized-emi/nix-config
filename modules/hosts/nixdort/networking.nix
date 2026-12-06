{
  den.aspects.nixdort.nixos = {
    services.resolved.enable = true;

    networking = {
      useDHCP = false;
      nameservers = [
        "100.100.100.100"
        "8.8.8.8"
        "1.1.1.1"
      ];
      interfaces = {
        enp5s0 = {
          ipv4.addresses = [
            {
              address = "192.168.0.204";
              prefixLength = 24;
            }
          ];
        };
        enp6s0 = {
          ipv4.addresses = [
            {
              address = "192.168.0.205";
              prefixLength = 24;
            }
          ];
        };
      };
      defaultGateway = "192.168.0.1";
    };
  };
}
