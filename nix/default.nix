{ self, inputs, ... }:
{
  flake = {
    # `homeModules.default` brings in the module; it is still off until enabled.
    homeModules = {
      default = self.modules.homeManager.hydebar;
      hydebar = self.modules.homeManager.hydebar;
    };

    # Use it as `package = pkgs.hydebar` once the overlay is applied.
    overlays.default = final: _prev: {
      hydebar = final.callPackage ./hydebar/_package.nix { src = inputs.src-hydebar; };
    };
  };
}