# hydenix-hydebar

An optional [hydenix](https://github.com/ClementBobin/hydenix) extension for
[HyDE-Project/hydebar](https://github.com/HyDE-Project/hydebar): hydebar status bar.

The upstream source is not copied here. It is downloaded at the revision pinned in
`.tack/pins.lock.json` and packaged by Nix. Upstream's own license applies to it.

Builds `hydebar` with the latest stable Rust from rust-overlay (the crate needs Rust 1.98+).

## Use

Nothing is enabled by default. Add the module to your Home Manager config and switch it on:

```nix
# flake.nix (tack: add `hydenix-hydebar` to your .tack/pins.toml)
inputs.hydenix-hydebar.url = "github:ClementBobin/hydenix-hydebar";

# home-manager
imports = [ inputs.hydenix-hydebar.homeModules.default ];
hydenix.extensions.hydebar.enable = true;
```

The package is also available as `packages.<system>.default` and `overlays.default`.

## Develop

```sh
nix build            # build into ./result
nix develop          # dev shell (or `direnv allow`)
tack update src      # move to upstream's newest commit, then commit the lock
```
