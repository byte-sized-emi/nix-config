{
  description = "Top-Level configuration";

  inputs = {
    self.submodules = true;
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    nixpkgs-stable.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";
    rayfish-nixpkgs.url = "github:debtquity/nixpkgs/init/pkgs/rayfish";
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    quadlet-nix = {
      url = "github:SEIAROTg/quadlet-nix";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.1.0";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };

    naersk.url = "github:nix-community/naersk";

    dms = {
      url = "github:AvengeMedia/DankMaterialShell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dms-plugin-registry = {
      url = "github:AvengeMedia/dms-plugin-registry";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # slippi-launcher = {
    #   url = "github:byte-sized-emi/slippi-launcher-flake";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    import-tree.url = "github:denful/import-tree";
    den.url = "github:denful/den";
    den-diagram.url = "github:denful/den-diagram";

    slippi.url = "github:lytedev/slippi-nix";
    slippi.inputs.nixpkgs.follows = "nixpkgs";
    llm-agents.url = "github:numtide/llm-agents.nix";
    pi = {
      url = "github:lukasl-dev/pi.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    cc-search = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "git+https://git.byte-sized.fyi/emilia/cc-search";
    };
    comin = {
      url = "github:nlewo/comin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    pi-bwrap-sandbox = {
      url = "git+https://git.byte-sized.fyi/emilia/pi-bwrap-sandbox";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # tangled.url = "git+https://tangled.org/did:plc:j5hmlfdrwkvtxm7cjmu7j2is";
    ncro = {
      url = "git+https://github.com/manic-systems/ncro";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sable = {
      url = "git+https://git.sable.moe/SableClient/sable-next?ref=refs/tags/latest";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };
  };

  outputs =
    inputs:
    let
      moduleSystem = (
        inputs.nixpkgs.lib.evalModules {
          modules = [ (inputs.import-tree ./modules) ];
          specialArgs.inputs = inputs;
        }
      );
    in
    moduleSystem.config.flake
    // {
      den.options = moduleSystem.options;
    };
}
