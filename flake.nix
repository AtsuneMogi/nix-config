{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    darwin.url = "github:LnL7/nix-darwin";
    darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, darwin, home-manager, ... }:
  let
    platformioOverlay = final: prev: {
      platformio =
        let
          # PlatformIO pins Marshmallow 3.26.1, which requires Flit Core 3.
          dependencies = map
            (dependency:
              if dependency.pname == "marshmallow" then
                dependency.overridePythonAttrs (_: {
                  build-system = [ prev.python3Packages.flit-core_3 ];
                })
              else
                dependency)
            prev.platformio.propagatedBuildInputs;
          pythonEnv = prev.platformio.passthru.python.withPackages (_: dependencies);
          interpreterPatch = prev.replaceVars
            "${prev.path}/pkgs/by-name/pl/platformio-core/interpreter.patch"
            { interpreter = pythonEnv.interpreter; };
        in
        prev.platformio.overrideAttrs (old: {
          propagatedBuildInputs = dependencies;
          patches = map
            (patch:
              if prev.lib.hasSuffix "-interpreter.patch" (builtins.baseNameOf (toString patch)) then
                interpreterPatch
              else
                patch)
            old.patches;
        });
    };
  in
  {
    # ============================================================
    # macOS (Darwin) Configurations
    # ============================================================
    darwinConfigurations.m1-macbook-air = darwin.lib.darwinSystem {
      system = "aarch64-darwin";
      modules = [
        { nixpkgs.overlays = [ platformioOverlay ]; }
        ./hosts/m1-macbook-air/darwin-configuration.nix

        home-manager.darwinModules.home-manager {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.atsune = { pkgs, ... }: {
            imports = [ ./hosts/m1-macbook-air/home.nix ];
            home.homeDirectory = pkgs.lib.mkForce "/Users/atsune";
            home.username = pkgs.lib.mkForce "atsune";
          };
        }
      ];
    };

    darwinConfigurations.m5-macbook-air = darwin.lib.darwinSystem {
      system = "aarch64-darwin";
      modules = [
        { nixpkgs.overlays = [ platformioOverlay ]; }
        ./hosts/m5-macbook-air/darwin-configuration.nix

        home-manager.darwinModules.home-manager {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.atsune = { pkgs, ... }: {
            imports = [ ./hosts/m5-macbook-air/home.nix ];
            home.homeDirectory = pkgs.lib.mkForce "/Users/atsune";
            home.username = pkgs.lib.mkForce "atsune";
          };
        }
      ];
    };
  };
}
