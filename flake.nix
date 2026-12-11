{
  description = "NixOS Hyprland - Exatio's flake";

  inputs = {

    /* nixpkgs */
    nixpkgs.url = "nixpkgs/nixos-unstable";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    lanzaboote.url = "github:nix-community/lanzaboote/v1.1.0";
    lanzaboote.inputs.nixpkgs.follows = "nixpkgs";

    /* hypr stuff */
    # Pinned to v0.56.1: 0.57.0 dropped hyprland.conf support and only reads
    # Lua config, which would silently empty our hyprlang config on boot.
    # v0.56.2 is the newest 0.56.x tag but isn't in hyprland.cachix.org and
    # fails to build from source (find_package(glaze) breaks under cmake 4.x,
    # falling back to a network FetchContent the Nix sandbox blocks). v0.56.1
    # is the newest 0.56.x that is cached and builds. Stay here until we
    # migrate to the Lua config.
    hyprland.url = "github:hyprwm/hyprland?ref=v0.56.1";

    hyprland-plugins.url = "github:hyprwm/hyprland-plugins";
    hyprland-plugins.inputs.hyprland.follows = "hyprland";
    
    hypr-darkwindow.url = "github:micha4w/Hypr-DarkWindow";
    hypr-darkwindow.inputs.hyprland.follows = "hyprland";

    /* misc */
    hardware.url = "github:nixos/nixos-hardware";

  };

  outputs = { self, nixpkgs, home-manager, lanzaboote, ... }@inputs:
  let
    system = "x86_64-linux";
    lib = nixpkgs.lib;
    pkgs = import nixpkgs {
      inherit system;
      config = {
        allowUnfree = true;
        permittedInsecurePackages = [
          "clion-2026.2.4.1"
        ];
      };
    };
    mkModules = isDesktop: [
          lanzaboote.nixosModules.lanzaboote
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.exatio = {
              imports = [
                ./home/exatio.nix
              ];
            };
            home-manager.extraSpecialArgs = { inherit inputs pkgs isDesktop; };
          }
        ];

  in {
  
    nixosConfigurations = {

      laptop = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = mkModules false ++ [ ./hosts/laptop ];
        specialArgs = { inherit inputs; isDesktop = false; };
        pkgs = pkgs;
      };

      desktop = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = mkModules true ++ [ ./hosts/desktop ];
        specialArgs = { inherit inputs; isDesktop = true; };
        pkgs = pkgs;
      };

    };

  };
}
