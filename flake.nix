{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    sops-nix = {
      url = "github:mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sopsidy.url = "github:timewave-computer/sopsidy";
    sopsidy.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      nixpkgs,
      sops-nix,
      sopsidy,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      nixosConfigurations.netcup = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          #sopsidy.nixosModules.default
          #sops-nix.nixosModules.default
          ./hardware-configuration.nix
        ];
      };
    };
}
