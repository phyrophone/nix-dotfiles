{
  outputs = { self }:
  let
    inputs = import ./.tack;
  in
  {
    nixosConfigurations = {
      pc = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/pc/default.nix
          inputs.disko.nixosModules.disko
          inputs.preservation.nixosModules.default
          inputs.hjem.nixosModules.default
          inputs.niri.nixosModules.niri
          inputs.nix-index-database.nixosModules.default
        ];
        specialArgs = { inherit inputs; };
      };
      server = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/server/default.nix
          inputs.disko.nixosModules.disko
          inputs.nix-index-database.nixosModules.default
        ];
        specialArgs = { inherit inputs; };
      };
      iso =
        let
          repo-src = ./.;
        in
        inputs.nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            "${inputs.nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix"
            "${inputs.nixpkgs}/nixos/modules/installer/cd-dvd/channel.nix"
            ./hosts/iso/default.nix
            inputs.nix-index-database.nixosModules.default
          ];
          specialArgs = { inherit inputs repo-src; };
        };
    };
  };
}
