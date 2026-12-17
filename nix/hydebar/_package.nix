{
  lib,
  rustPlatform,
  makeWrapper,
  pkg-config,
  libxkbcommon,
  wayland,
  vulkan-loader,
  libGL,
  libpulseaudio,
  pipewire,
  systemd,
  aws-lc,
  src,
}:
let
  runtimeLibs = [ libxkbcommon vulkan-loader libGL wayland libpulseaudio pipewire ];
in
rustPlatform.buildRustPackage {
  pname = "hydebar";
  version = (lib.importTOML "${src}/Cargo.toml").workspace.package.version;

  inherit src;

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "iced_layershell-0.2.1" = "sha256-81PcwFdCXwVKRhGJ8hKyHpAKirJXIVlENBs+a6BZFGw=";
      "softbuffer-0.4.8" = "sha256-LNIu+2Gjylg0WPBTuyq/0z+rfjmult5T47xCJ33l2Dk=";
    };
  };

  nativeBuildInputs = [
    pkg-config
    makeWrapper
    rustPlatform.bindgenHook
  ];
  # nixpkgs makes aws-lc-sys link the system AWS-LC
  buildInputs = [ libxkbcommon wayland libpulseaudio pipewire systemd aws-lc ];

  doCheck = false;

  postInstall = ''
    install -Dm644 assets/dbus/org.freedesktop.Notifications.service $out/share/dbus-1/services/org.freedesktop.Notifications.service
  '';

  postFixup = ''
    wrapProgram $out/bin/hydebar --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibs}
  '';

  meta = {
    description = "Wayland status bar for HyDE";
    homepage = "https://github.com/HyDE-Project/hydebar";
    license = lib.licenses.gpl3Plus;
    mainProgram = "hydebar";
    platforms = lib.platforms.linux;
  };
}