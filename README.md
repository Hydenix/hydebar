<p align="center">
  <img alt="header" src="https://shieldcn.dev/header/glow.svg?title=hydebar&amp;subtitle=Wayland+status+bar+for+HyDE&amp;logo=https%3A%2F%2Fraw.githubusercontent.com%2FHydenix%2F.github%2Fmain%2Fimg%2Fhydenix-icon-snowflake-hex-dark.svg&amp;mode=dark" />
</p>

<p align="center">
  <a href="https://github.com/Hydenix/hydebar"><img alt="GitHub stars" src="https://shieldcn.dev/github/Hydenix/hydebar/stars.svg" /></a>
  <a href="https://github.com/Hydenix/hydebar/commits"><img alt="Last commit" src="https://shieldcn.dev/github/Hydenix/hydebar/last-commit.svg" /></a>
  <a href="https://github.com/Hydenix/hydebar/actions/workflows/check.yml"><img alt="CI status" src="https://github.com/Hydenix/hydebar/actions/workflows/check.yml/badge.svg" /></a>
</p>

## Overview

An optional [hydenix](https://github.com/Hydenix/shell) extension for [HyDE-Project/hydebar](https://github.com/HyDE-Project/hydebar). It installs `hydebar`, a Wayland status bar for HyDE.

- 📊 Status bar for Wayland
- 🔔 Can own the desktop notification service
- 🔌 Off until you enable it

## Usage

Nothing is enabled by default.

### With flakes (`flake.lock`)

No tack needed. Add the input to your `flake.nix`:

```nix
inputs = {
  hydenix.url = "github:Hydenix/shell";
  hydenix-hydebar.url = "github:Hydenix/hydebar";
};
```

```sh
nix flake lock            # records the version in flake.lock
nix flake update hydenix-hydebar   # later: move to the newest commit
```

### With tack (`.tack/pins.toml`)

```toml
[inputs.hydenix-hydebar]
url = "github:Hydenix/hydebar"
```

```sh
tack update hydenix-hydebar
```

### Enable it

In your Home Manager config:

```nix
{ inputs, ... }:
{
  imports = [ inputs.hydenix-hydebar.homeModules.default ];
  hydenix.extensions.hydebar.enable = true;
}
```

Your module needs `inputs` passed in through `home-manager.extraSpecialArgs = { inherit inputs; };`, which the hydenix template already does.

## Options

All options live under `hydenix.extensions.hydebar`.

| Option | Default | Description |
| --- | --- | --- |
| `enable` | `false` | Turn the extension on |
| `package` | this flake's package | Package to install from |
| `installNotificationService` | `false` | Install the D-Bus file so hydebar owns `org.freedesktop.Notifications` |

The package is also available as `packages.<system>.default` and `overlays.default`.

## Development

```sh
nix build            # build into ./result
nix develop          # dev shell (or `direnv allow`)
tack update src      # move to upstream's newest commit, then commit the lock
```

## License

The upstream source is not copied here. It is downloaded at the revision pinned in `.tack/pins.lock.json` and packaged by Nix. Upstream's own license applies to it.

## Contributing

1. Fork this repository.
2. Create a branch and make your change in your fork.
3. Open a pull request against this repository.

<p align="center">
  <a href="https://github.com/Hydenix/hydebar/graphs/contributors"><img alt="contributors" src="https://shieldcn.dev/contributors/Hydenix/hydebar.svg?mode=dark" /></a>
</p>
