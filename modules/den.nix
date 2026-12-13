{
  inputs,
  den,
  lib,
  ...
}:
{
  imports = [
    inputs.den.flakeModule
    (inputs.den.namespace "apps" false)
    (inputs.den.namespace "stacks" false)
  ];

  den.default.includes = [ den.aspects.per-system ];

  den.schema.user.classes = lib.mkDefault [ "homeManager" ];

  den.hosts.x86_64-linux = {
    nixlaptop = {
      users.emilia = { };
      # ray = {
      #   id = "db9bd2e0329935be585fdbe409c1c3bd546d0a324e1e4f3ff892dc3b2f536028";
      #   networks.core.operator = true;
      #   # identity secret is in secrets.yaml -> seeds /etc/rayfish/secret_key
      #   hasSecret = true;
      # };
    };
    nixda = {
      users.emilia = { };
      # ray = {
      #   id = "";
      #   networks.core = { };
      # };
    };
    nixnest = {
      users.emilia = { };
      ipv4 = "192.168.0.201";
      # ray = {
      #   id = "";
      #   networks.core = { };
      # };
    };
    nixdort = {
      users.emilia = { };
      ipv4 = "192.168.0.204";
      # ray = {
      #   id = "";
      #   networks.core = { };
      # };
    };
  };

  den.ray-networks = {
    core.id = "a95d0d38f538157e1b1b5463320506a1feee724a7829782cec2585e9a81515a5";
  };

  den.schema.host.includes = [
    den.batteries.user-aspects
    den.batteries.hostname
    den.aspects.boot
    den.aspects.nix-settings
    den.aspects.secrets
    den.aspects.tailscale
  ];

  # maybe add <den/host-aspects>?
  # https://den.denful.dev/reference/batteries/#denbatterieshost-aspects
  den.schema.user.includes = [
    den.batteries.define-user
    den.aspects.secrets
  ];

  den.aspects.emilia.includes = [
    den.batteries.primary-user
  ];
}
