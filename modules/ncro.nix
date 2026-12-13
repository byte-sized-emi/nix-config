{ inputs, ... }:
{
  den.aspects.ncro.nixos = { lib, ... }: {
    imports = [ inputs.ncro.nixosModules.default ];
    services.ncro = {
      enable = true;
      settings = {
        # from nix-settings.nix
        upstreams = [
          {
            url = "https://cache.nixos.org";
            priority = 10;
            public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
          }
          {
            url = "https://niri.cachix.org";
            priority = 15;
            public_key = "niri.cachix.org-1:Wv0OmO7PsuocRKzfDoJ3mulSl7Z6oezYhGhR+3W2964=";
          }
          {
            url = "https://cache.numtide.com";
            priority = 15;
            public_key = "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=";
          }
        ];
        cache.negative_ttl = "1m";
        discovery = {
          enabled = true;
          priority = 10; # cache.nixos.org is priority 10, lower is preferred
          discovery_time = "60s";
          address_family = "ipv4";
        };
        logging.timestamps = false;
      };
    };

    # Point Nix at the proxy. By default the module appends every configured
    # upstream public_key/public_keys, plus the fallback_cache public keys when
    # fallback is enabled, to nix.settings.trusted-public-keys; set
    # services.ncro.addUpstreamPublicKeys = false to manage those keys yourself.
    # NOTE: ncro needs to be the *only* substituter if you wish to benefit
    # from its capabilities fully. If there are other substituters in your
    # list, or if you don't mkForce this option, ncro will perform less
    # efficiently.
    nix.settings.substituters = lib.mkForce [ "http://localhost:8080" ];
  };
}
