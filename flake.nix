{
  #inputs.nixos-facter-modules.url = "github:numtide/nixos-facter-modules";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lemvotes = {
      url = "github:gragorther/votes";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      disko,
      sops-nix,
      lemvotes,
      ...
    }:
    let
      system = "x86_64-linux";
    in
    {
      nixosConfigurations.netcup = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          lemvotes.nixosModules.default
          disko.nixosModules.disko
          ./configuration.nix
          sops-nix.nixosModules.sops
          ./hardware-configuration.nix
        ];
      };
      # tested with 2GB/2CPU droplet, 1GB droplets do not have enough RAM for kexec

      # Use this for all other targets
      # nixos-anywhere --flake .#generic --generate-hardware-config nixos-generate-config ./hardware-configuration.nix <hostname>
      # nixosConfigurations.generic = nixpkgs.lib.nixosSystem {
      #   system = "x86_64-linux";
      #   modules = [
      #     disko.nixosModules.disko
      #     ./configuration.nix
      #     ./hardware-configuration.nix
      #   ];
      # };

      # Slightly experimental: Like generic, but with nixos-facter (https://github.com/numtide/nixos-facter)
      # nixos-anywhere --flake .#generic-nixos-facter --generate-hardware-config nixos-facter facter.json <hostname>
      # nixosConfigurations.generic-nixos-facter = nixpkgs.lib.nixosSystem {
      #   system = "x86_64-linux";
      #   modules = [
      #     disko.nixosModules.disko
      #     ./configuration.nix
      #     nixos-facter-modules.nixosModules.facter
      #     {
      #       config.facter.reportPath =
      #         if builtins.pathExists ./facter.json then
      #           ./facter.json
      #         else
      #           throw "Have you forgotten to run nixos-anywhere with `--generate-hardware-config nixos-facter ./facter.json`?";
      #     }
      #   ];
      # };
    };
}
