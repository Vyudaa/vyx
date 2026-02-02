{ inputs, nix-darwin, ... }:
{
  flake = {
    nixosConfigurations = {
      vynix = inputs.nixpkgs.lib.nixosSystem {
        modules = [
          (
            { pkgs, ... }:
            {
              imports = [ ./configuration.nix ];
            }
          )
        ];

      };
    };
    darwinConfigurations = {
      vymac = nix-darwin.lib.darwinSystems {
        modules = [
        ];
      };
    };
  };
}
