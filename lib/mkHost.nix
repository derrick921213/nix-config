{
  self,
  nixpkgs,
  nixpkgs-stable,
  nix-darwin,
  home-manager-stable,
  home-manager-unstable,
  inputs,
  ...
}: let
  mkPkgsFor = {
    system,
    nixpkgsSrc ? nixpkgs,
    overlays ? [],
    allowUnfree ? true,
  }:
    import nixpkgsSrc {
      inherit system overlays;
      config.allowUnfree = allowUnfree;
    };

  mkDarwinHost = {
    system,
    user,
    hostModule,
    pkgs,
    extraModules ? [],
    hostMeta ? {},
    specialArgs ? {},
  }:
    nix-darwin.lib.darwinSystem {
      inherit system pkgs;
      specialArgs = specialArgs // {inherit self user hostMeta;};
      modules =
        [
          hostModule
          (import (self + "/hosts/common/darwin-common.nix"))
        ]
        ++ extraModules;
    };

  # Shared by nixosSystem and colmena, so both evaluate the same host.
  mkNixosArgs = {
    user,
    hostModule,
    stateVersion ? "25.11",
    homeManagerModule,
    extraModules ? [],
    hostMeta ? {},
    specialArgs ? {},
  }: {
    specialArgs = specialArgs // {inherit self user hostMeta;};
    modules =
      [
        hostModule
        homeManagerModule
        {system.stateVersion = stateVersion;}
        (import (self + "/hosts/common/nixos-common.nix"))
      ]
      ++ extraModules;
  };

  mkNixosHost = {
    system,
    pkgs,
    nixpkgsSrc,
    ...
  } @ args:
    nixpkgsSrc.lib.nixosSystem ({inherit system pkgs;}
      // mkNixosArgs (removeAttrs args ["system" "pkgs" "nixpkgsSrc"]));

  mkHome = {
    system,
    user,
    homeModule,
    pkgs,
    homeManagerSrc ? home-manager-unstable,
    extraModules ? [],
    hostMeta ? {},
    extraSpecialArgs ? {},
  }:
    homeManagerSrc.lib.homeManagerConfiguration {
      inherit pkgs;
      modules = [homeModule] ++ extraModules;
      extraSpecialArgs = extraSpecialArgs // {inherit self user hostMeta;};
    };

  mkOutputs = {
    inputs,
    overlays ? [],
    allowUnfree ? true,
  }: let
    defs = import (self + "/hosts/defs.nix") {inherit self inputs;};

    mkPkgsUnstable = system:
      mkPkgsFor {
        inherit system overlays allowUnfree;
        nixpkgsSrc = nixpkgs;
      };

    mkPkgsStable = system:
      mkPkgsFor {
        inherit system overlays allowUnfree;
        nixpkgsSrc = nixpkgs-stable;
      };

    mkDarwinSet = nixpkgs.lib.mapAttrs' (name: spec: {
      name = name;
      value = mkDarwinHost {
        system = spec.system;
        user = spec.user;
        hostModule = spec.module;
        # ponytail: darwin always tracks unstable (nix-darwin master); pkgsChannel ignored here.
        pkgs = mkPkgsUnstable spec.system;
        extraModules = spec.extraModules or [];
        hostMeta = spec;
        specialArgs = {
          inherit inputs;
          hostname = name;
        };
      };
    }) (defs.darwin or {});

    nixosHostParams = nixpkgs.lib.mapAttrs (name: spec: let
      unstable = (spec.pkgsChannel or "stable") == "unstable";
    in {
      system = spec.system;
      user = spec.user;
      hostModule = spec.module;
      stateVersion = spec.stateVersion or "25.11";
      extraModules = spec.extraModules or [];
      hostMeta = spec;
      pkgs =
        if unstable
        then mkPkgsUnstable spec.system
        else mkPkgsStable spec.system;
      nixpkgsSrc =
        if unstable
        then nixpkgs
        else nixpkgs-stable;
      homeManagerModule =
        if unstable
        then home-manager-unstable.nixosModules.home-manager
        else home-manager-stable.nixosModules.home-manager;
      specialArgs = {
        inherit inputs;
        hostname = name;
      };
    }) (defs.nixos or {});

    mkNixosSet = nixpkgs.lib.mapAttrs (_: mkNixosHost) nixosHostParams;

    # Per-host { pkgs, nixpkgsSrc, specialArgs, modules } for colmena.
    nixosHostArgs = nixpkgs.lib.mapAttrs (_: p:
      {inherit (p) pkgs nixpkgsSrc;}
      // mkNixosArgs (removeAttrs p ["system" "pkgs" "nixpkgsSrc"]))
    nixosHostParams;

    mkHomeSet = nixpkgs.lib.mapAttrs' (name: spec: let
      stable = (spec.pkgsChannel or "unstable") == "stable";
    in {
      name = name;
      value = mkHome {
        system = spec.system;
        user = spec.user;
        homeModule = spec.module;
        pkgs =
          if stable
          then mkPkgsStable spec.system
          else mkPkgsUnstable spec.system;
        homeManagerSrc =
          if stable
          then home-manager-stable
          else home-manager-unstable;
        extraModules = spec.extraModules or [];
        hostMeta = spec;
        extraSpecialArgs = {
          inherit inputs;
          hostname = name;
        };
      };
    }) (defs.hm or {});
  in {
    darwinConfigurations = mkDarwinSet;
    nixosConfigurations = mkNixosSet;
    homeConfigurations = mkHomeSet;
    inherit nixosHostArgs;
    hosts = {
      darwin = builtins.attrNames mkDarwinSet;
      nixos = builtins.attrNames mkNixosSet;
      home = builtins.attrNames mkHomeSet;
    };
  };
in {
  inherit mkPkgsFor mkDarwinHost mkNixosHost mkHome mkOutputs;
}
