{
  description = "GPD Pocket 4 hardware fixes and tools for NixOS";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable-small";
    nixos-hardware.url = "github:NixOS/nixos-hardware";
    nixos-hardware.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixos-hardware,
    }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      touch = ./modules/touchscreen-touchpad;
    in
    {
      nixosModules = {
        default = {
          imports = [
            nixos-hardware.nixosModules.gpd-pocket-4
            ./modules/usb.nix
            ./modules/speakers.nix
          ];
        };
        usb = {
          imports = [ ./modules/usb.nix ];
        };
        speakers = {
          imports = [ ./modules/speakers.nix ];
        };
        touchscreen-touchpad = {
          imports = [ touch ];
        };
      };

      packages.${system} = {
        touchscreen-touchpad = pkgs.callPackage (touch + "/touchscreen-touchpad.nix") { };
        touchscreen-touchpad-panel = pkgs.callPackage (touch + "/touchscreen-touchpad-panel.nix") { };
        touchscreen-touchpad-overlay = pkgs.callPackage (touch + "/touchscreen-touchpad-overlay.nix") { };
        modem-imei = pkgs.writeShellApplication {
          name = "modem-imei";
          runtimeInputs = [
            pkgs.coreutils
            pkgs.systemd
            pkgs.util-linux
          ];
          text = nixpkgs.lib.removePrefix "#!/usr/bin/env bash\n" (builtins.readFile ./bin/modem-imei);
        };
      };

      checks.${system} = self.packages.${system} // {
        modules =
          let
            host = nixpkgs.lib.nixosSystem {
              inherit system;
              modules = builtins.attrValues self.nixosModules ++ [
                {
                  system.stateVersion = "26.05";
                  boot.isContainer = true;
                }
              ];
            };
            cfg = host.config;
          in
          assert cfg.services.pipewire.enable;
          assert cfg.hardware.uinput.enable;
          assert builtins.isString cfg.system.build.toplevel.drvPath;
          pkgs.runCommand "check-gpdhacks" { } ''
            ${self.packages.${system}.modem-imei}/bin/modem-imei --help
            touch "$out"
          '';
      };
    };
}
