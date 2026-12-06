{
  description = "NixOS 26.11 live workspace image";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      configuration = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [ ./configuration.nix ];
      };
    in
    {
      nixosConfigurations.workspace = configuration;
      packages.${system}.iso = configuration.config.system.build.isoImage;
    };
}
