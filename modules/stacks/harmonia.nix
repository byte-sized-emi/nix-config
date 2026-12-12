{
  stacks.harmonia.nixos =
    { config, ... }:
    {
      sops.secrets."nix/cache_key".mode = "0400";

      services.harmonia.cache = {
        enable = true;
        # systemd reads the key as root and hands it to harmonia via LoadCredential,
        # so it stays root-only even though the service runs as DynamicUser.
        signKeyPaths = [ config.sops.secrets."nix/cache_key".path ];
        settings = {
          bind = "[::]:5000";
          workers = 4;
        };
      };

      networking.firewall.allowedTCPPorts = [ 5000 ];

      # nixpkgs' avahi defaults disable all publishing, which makes the daemon
      # reject the service record below with "Not permitted".
      services.avahi = {
        enable = true;
        openFirewall = true;
        settings.publish = {
          disable-publishing = false;
          disable-user-service-publishing = false;
          publish-addresses = true;
        };
      };

      # harmonia does not register itself with avahi, and ncro discovers peers
      # by browsing _nix-serve._tcp.local, so the record is written by hand.
      environment.etc."avahi/services/harmonia.service".text = ''
        <?xml version="1.0" standalone='no'?>
        <!DOCTYPE service-group SYSTEM "avahi-service.dtd">
        <service-group>
          <name replace-wildcards="yes">nix-serve on %h</name>
          <service>
            <type>_nix-serve._tcp</type>
            <port>5000</port>
          </service>
        </service-group>
      '';
    };
}
