{
  apps.rbw.homeManager = { pkgs, ... }: {
    programs.rbw = {
      enable = true;
      settings = {
        email = "emilia@byte-sized.fyi";
        base_url = "https://secrets.byte-sized.fyi";
        pinentry = pkgs.pinentry-all;
      };
    };
  };
}
