{ den, ... }:
{
  den.aspects.nixda = {
    includes = [
      den.aspects.auto-update
      den.aspects.auto-update.desktop
      den.aspects.graphical
      den.aspects.nh
      den.aspects.rayfish
      den.aspects.syncthing
      (den.batteries.unfree [
        "nvidia-x11"
        "nvidia-settings"
        "nvidia-kernel-modules"
      ])
    ];

    nixos = { config, host, ... }: {
      sops.secrets."rayfish/identities/${host.hostName}/secret-key" = { };

      services.rayfish = {
        enable = true;
        secretFile = config.sops.secrets."rayfish/identities/${host.hostName}/secret-key".path;
        networks = {
          core = {
            open = false;
            roomId = den.ray-networks.core.id;
          };
        };
      };

      boot.kernelModules = [ "ntsync" ];
      services.xserver.videoDrivers = [ "nvidia" ];

      hardware.nvidia = {
        # Modesetting is required.
        modesetting.enable = true;

        # Nvidia power management. Experimental, and can cause sleep/suspend to fail.
        # Enable this if you have graphical corruption issues or application crashes after waking
        # up from sleep. This fixes it by saving the entire VRAM memory to /tmp/ instead
        # of just the bare essentials.
        powerManagement.enable = true;

        # Fine-grained power management. Turns off GPU when not in use.
        # Experimental and only works on modern Nvidia GPUs (Turing or newer).
        powerManagement.finegrained = false;

        # Use the NVidia open source kernel module (not to be confused with the
        # independent third-party "nouveau" open source driver).
        # Support is limited to the Turing and later architectures. Full list of
        # supported GPUs is at:
        # https://github.com/NVIDIA/open-gpu-kernel-modules#compatible-gpus
        # Only available from driver 515.43.04+
        # Currently alpha-quality/buggy, so false is currently the recommended setting.
        open = false;

        # Enable the Nvidia settings menu,
        # accessible via `nvidia-settings`.
        nvidiaSettings = true;

        # Optionally, you may need to select the appropriate driver version for your specific GPU.
        # package = config.boot.kernelPackages.nvidiaPackages.latest;
        package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
      };

      system.stateVersion = "25.11"; # Did you read the comment?
    };

    provides.to-users.homeManager = {
      wayland.windowManager.niri.settings.output = {
        _args = [ "DP-3" ];
        mode = "2560x1440@179.998";
      };
    };
  };
}
