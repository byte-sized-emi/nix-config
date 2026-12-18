{
  apps.irc = {
    homeManager = { config, ... }: {
      sops.secrets."irc/libera/pw" = { };
      sops.secrets."irc/hackint/pw" = { };

      programs.halloy = {
        enable = true;
        settings = {
          actions = {
            sidebar = {
              channel = "replace-pane";
              query = "replace-pane";
              server = "replace-pane";
            };
          };
          # emilia.irc (at) byte-sized.fyi
          servers = {
            Libera = {
              server = "irc.libera.chat";
              use_tls = true;
              nickname = "byte-sized-emi";
              channels = [
                "#halloy"
                "#networking"
                "#rust"
                "#security"
                "#soju"
                "#nixos"
              ];
              sasl.plain = {
                username = "byte-sized-emi";
                password_file = config.sops.secrets."irc/libera/pw".path;
              };
            };
            Starlight = {
              server = "starlightnet.work";
              use_tls = true;
              nickname = "byte-sized-emi";
              channels = [
                "#public"
                "#general"
              ];
            };
            Hackint = {
              server = "irc.hackint.org";
              use_tls = true;
              nickname = "byte-sized-emi";
              channels = [
                "#hackint"
                "#40c3"
                "#dn42"
                "#nixos"
              ];
              sasl.plain = {
                username = "byte-sized-emi";
                password_file = config.sops.secrets."irc/hackint/pw".path;
              };
            };
          };
        };
        # themes = { };
      };
    };
  };
}
