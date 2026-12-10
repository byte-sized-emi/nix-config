{
  apps.vicinae = {
    homeManager =
      {
        config,
        pkgs,
        ...
      }:
      {
        programs.vicinae = {
          enable = true;
          systemd = {
            enable = true;
            autoStart = true;
          };
          settings = {
            pop_to_root_on_close = true;
            rootSearch.searchFiles = false;
            close_on_focus_loss = true;
            launcher_window.layer_shell.layer = "overlay";
            launcher_window.opacity = 0.9;
            theme = {
              light = {
                name = "vicinae-light";
                icon_theme = "Papirus-Light";
              };
              dark = {
                name = "vicinae-dark";
                icon_theme = "Papirus-Dark";
              };
            };
            providers = {
              "@ricoberger/gitmoji".preferences = {
                copy = "code";
                action = "paste";
              };
              "@dagimg-dot/wifi-commander".preferences = {
                network-cli-tool = "nmcli";
              };
              clipboard.preferences = {
                encryption = true;
              };
              files.preferences = {
                autoIndexing = true;
                excludedIndexingPaths = [ ];
                indexingPaths = [
                  "/home/emilia/mnt"
                  "/home/emilia/Ablage"
                  "/home/emilia/Documents"
                ];
              };
            };
          };

          # extension names: https://github.com/vicinaehq/extensions/tree/main/extensions
          # raycast extensions come from https://github.com/raycast/extensions
          extensions =
            let
              extensionsRepo = pkgs.fetchFromGitHub {
                owner = "vicinaehq";
                repo = "extensions";
                rev = "85282aa0fee6a3b8563db89f1874833c9e33e231";
                sha256 = "sha256-XMuPu1ycx4aXiBuxwabMSAMYGhimZaEvfkPSf0GgneY=";
              };
              mkVicinaeExtension =
                name:
                config.lib.vicinae.mkExtension {
                  name = name;
                  src = extensionsRepo + "/extensions/${name}";
                };
            in
            [
              # (mkVicinaeExtension "systemd") # currently non-functional
              # (mkVicinaeExtension "bluetooth")
              (mkVicinaeExtension "nix")
              (mkVicinaeExtension "wifi-commander")
              (mkVicinaeExtension "niri")
              (mkVicinaeExtension "power-profile")
              (mkVicinaeExtension "zed-recents")
              (mkVicinaeExtension "bitwarden")
              (config.lib.vicinae.mkRayCastExtension {
                name = "gitmoji";
                sha256 = "sha256-xYrn+dnKaA0ghCR32zTSpj0aPWH2Xp8yc4NZMLqukUA=";
                rev = "265957a2237e8b424e9a8f2f4ed6e8efbce56f8e";
              })
            ];
        };
      };
  };
}
