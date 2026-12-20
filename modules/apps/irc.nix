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
              buffer = "replace-pane";
            };
            buffer = {
              text_input.auto_format = "markdown";
              click_channel_name = "replace-pane";
              click_highlight = "replace-pane";
              click_nickname = "replace-pane";
              join_channel = "replace-pane";
              open_internal = "replace-pane";
              message_channel = "replace-pane";
              message_user = "replace-pane";
            };
          };
          notification = {
            monitored_online.show = true;
            monitored_offline.show = true;
          };
          buffer.server_messages = {
            join.smart = 900;
            part.smart = 900;
            quit.smart = 900;
            change_nick.smart = 900;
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
