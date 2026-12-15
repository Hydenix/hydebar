{ inputs, ... }:
let
  build = pkgs: pkgs.callPackage ./_package.nix { inherit (inputs) src; };
in
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages = {
        hydebar = build pkgs;
        default = self'.packages.hydebar;
      };
      checks.hydebar = self'.packages.hydebar;
    };

  # For consumers that want it built with their own nixpkgs.
  flake.overlays.default = final: _prev: { hydebar = build (final.extend (import inputs.rust-overlay)); };
}
